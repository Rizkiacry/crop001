import cv2
import numpy as np

try:
    img = cv2.imread('crop_08_beige.png')
    if img is None:
        print("Error: Could not read image.")
        exit(1)

    print(f"Image shape: {img.shape}")

    # Find unique colors and their counts
    colors, counts = np.unique(img.reshape(-1, 3), axis=0, return_counts=True)
    
    # Sort by count
    sorted_indices = np.argsort(-counts)
    
    print("Top 5 dominant colors (BGR) and counts:")
    for i in range(min(5, len(colors))):
        color = colors[sorted_indices[i]]
        count = counts[sorted_indices[i]]
        print(f"Color: {color}, Count: {count}")
    
    # Check if we can find a beige-like color
    # Beige is roughly (245, 245, 220) in RGB -> (220, 245, 245) in BGR (if strictly beige)
    # But often it's just an off-white.

    # Sample corners to get background color
    corners = [
        img[0, 0],
        img[0, -1],
        img[-1, 0],
        img[-1, -1]
    ]
    avg_bg = np.mean(corners, axis=0)
    print(f"Average corner color (BGR): {avg_bg}")

    # Convert to HSV might be better for color segmentation but let's try simple distance in BGR first
    # Or just check unique colors if it's a digital image
    
    # Calculate mask based on distance from background color
    # Let's say tolerance of 10-20
    lower = np.array(avg_bg - 20)
    upper = np.array(avg_bg + 20)
    mask = cv2.inRange(img, lower, upper)
    
    # Invert mask (background is white/255 in mask, we want foreground)
    fg_mask = cv2.bitwise_not(mask)
    
    # Count non-zero pixels
    print(f"Foreground pixels: {np.count_nonzero(fg_mask)}")
    
except Exception as e:
    print(f"Error: {e}")
