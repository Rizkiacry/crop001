import cv2
import numpy as np

def generate_overlay():
    img_path = 'crop_08_beige.png'
    output_svg_path = 'overlay.svg'
    
    # Load image
    img = cv2.imread(img_path)
    if img is None:
        print(f"Failed to load {img_path}")
        return

    height, width = img.shape[:2]
    
    # Define Beige color range (BGR)
    # Based on analysis: [179 230 255] and [161 222 255]
    # Let's set a generous range around these.
    # B: 160-180 -> 150-190
    # G: 220-230 -> 210-240
    # R: 255 -> 240-255
    
    lower_beige = np.array([150, 210, 240])
    upper_beige = np.array([190, 240, 255])
    
    # Create mask: 255 where beige, 0 otherwise
    mask = cv2.inRange(img, lower_beige, upper_beige)
    
    # Refine mask: close small holes inside beige that might be noise
    kernel = np.ones((3,3), np.uint8)
    mask = cv2.morphologyEx(mask, cv2.MORPH_CLOSE, kernel, iterations=2)
    
    # Find contours
    # We want holes inside the beige.
    # RETR_CCOMP retrieves all contours and organizes them into a two-level hierarchy.
    # At the top level, there are external boundaries of the components.
    # At the second level, there are boundaries of the holes.
    # If mask is White(Beige), then the "External" contour is the boundary of the Beige Plate.
    # The "Holes" inside are the components.
    
    contours, hierarchy = cv2.findContours(mask, cv2.RETR_CCOMP, cv2.CHAIN_APPROX_SIMPLE)
    
    if hierarchy is None:
        print("No contours found.")
        return

    # Hierarchy format: [Next, Previous, First_Child, Parent]
    # We want contours that HAVE a parent (i.e., they are holes inside a beige region).
    # Assuming the beige plate is the main external contour.
    
    component_rects = []
    
    for i, contour in enumerate(contours):
        parent_idx = hierarchy[0][i][3]
        
        # If parent_idx != -1, it means this contour is inside another contour (a hole in the beige)
        if parent_idx != -1:
            # Filter by area to remove noise
            area = cv2.contourArea(contour)
            if area > 50: # Minimum area threshold
                x, y, w, h = cv2.boundingRect(contour)
                component_rects.append((x, y, w, h))
    
    print(f"Found {len(component_rects)} components.")
    
    # Generate SVG
    svg_content = [
        f'<svg xmlns="http://www.w3.org/2000/svg" width="{width}" height="{height}" viewBox="0 0 {width} {height}" preserveAspectRatio="xMidYMid meet">'
    ]
    
    for x, y, w, h in component_rects:
        # Drawing rectangles similar to example_01.svg (black fill)
        # Or maybe stroke only? The example had fill="black".
        # If the user wants an "overlay", fill might obscure the object if opacity is 1.
        # But based on "similar to... example_01.svg" which had fill="black", I will use fill="black".
        # Wait, if I fill it with black, I cover the component.
        # Maybe the example_01.svg was a MASK?
        # The user said "overlay".
        # If I look at main.typ: #place(..., image("example_01.svg"))
        # If it's filled black, it will just show black boxes on top of the image.
        # That sounds like a mask or a redacted view.
        # But maybe that's what the user wants.
        # I'll stick to the example style: fill="black".
        svg_content.append(f'  <rect x="{x}" y="{y}" width="{w}" height="{h}" fill="black"/>')
        
    svg_content.append('</svg>')
    
    with open(output_svg_path, 'w') as f:
        f.write('\n'.join(svg_content))
    
    print(f"Saved {output_svg_path}")

if __name__ == "__main__":
    generate_overlay()
