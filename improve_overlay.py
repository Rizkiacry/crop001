import cv2
import numpy as np

def generate_overlay():
    img_path = 'crop_08_beige.png'
    output_svg_path = 'overlay.svg'
    
    img = cv2.imread(img_path)
    if img is None:
        return

    height, width = img.shape[:2]
    
    # 1. Beige mask
    lower_beige = np.array([140, 190, 220])
    upper_beige = np.array([215, 255, 255])
    beige_mask = cv2.inRange(img, lower_beige, upper_beige)

    # 2. White mask
    lower_white = np.array([245, 245, 245])
    upper_white = np.array([255, 255, 255])
    white_mask = cv2.inRange(img, lower_white, upper_white)

    # 3. FG mask (everything NOT beige and NOT white)
    combined_mask = cv2.bitwise_or(beige_mask, white_mask)
    fg_mask = cv2.bitwise_not(combined_mask)
    
    # 4. Clean up FG mask slightly
    kernel = np.ones((2,2), np.uint8)
    fg_mask = cv2.morphologyEx(fg_mask, cv2.MORPH_OPEN, kernel, iterations=1)

    # 5. Find and remove the largest component (likely the board border outline)
    num_labels, labels, stats, centroids = cv2.connectedComponentsWithStats(fg_mask, connectivity=8)
    if num_labels > 1:
        # Find index of component with largest area (excluding background 0)
        largest_label = 1 + np.argmax(stats[1:, cv2.CC_STAT_AREA])
        
        # If the largest component is huge (covers most of the board area), remove it
        if stats[largest_label, cv2.CC_STAT_WIDTH] > width * 0.8:
            fg_mask[labels == largest_label] = 0
            # Also re-detect components
            num_labels, labels, stats, centroids = cv2.connectedComponentsWithStats(fg_mask, connectivity=8)

    # 6. Generate SVG
    svg_content = [
        f'<svg xmlns="http://www.w3.org/2000/svg" width="{width}" height="{height}" viewBox="0 0 {width} {height}" preserveAspectRatio="xMidYMid meet">'
    ]
    
    count = 0
    for i in range(1, num_labels):
        x = stats[i, cv2.CC_STAT_LEFT]
        y = stats[i, cv2.CC_STAT_TOP]
        w = stats[i, cv2.CC_STAT_WIDTH]
        h = stats[i, cv2.CC_STAT_HEIGHT]
        area = stats[i, cv2.CC_STAT_AREA]
        
        if area < 5:
            continue
            
        svg_content.append(f'  <rect x="{x}" y="{y}" width="{w}" height="{h}" fill="black"/>')
        count += 1
            
    svg_content.append('</svg>')
    
    with open(output_svg_path, 'w') as f:
        f.write('\n'.join(svg_content))
    
    print(f"Saved {output_svg_path} with {count} components.")

if __name__ == "__main__":
    generate_overlay()
