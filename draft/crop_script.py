import xml.etree.ElementTree as ET
from PIL import Image
import os

def crop_images(svg_path, image_path):
    # Parse SVG
    tree = ET.parse(svg_path)
    root = tree.getroot()
    
    # Namespace handling might be needed if the svg tag has xmlns
    # The provided svg has xmlns="http://www.w3.org/2000/svg"
    ns = {'svg': 'http://www.w3.org/2000/svg'}
    
    # Find all rects
    # Try finding with namespace first, then without if that fails (though strict parsing usually requires it)
    rects = root.findall('.//svg:rect', ns)
    if not rects:
        rects = root.findall('.//rect') # Fallback if namespace stripping happens or different parser behavior
        
    print(f"Found {len(rects)} rectangles in SVG.")
    
    if not rects:
        print("No rectangles found. Exiting.")
        return

    # Open Image
    try:
        img = Image.open(image_path)
    except FileNotFoundError:
        print(f"Image {image_path} not found.")
        return

    # Ensure output directory exists (we'll just use current dir for now based on prompt)
    
    for i, rect in enumerate(rects):
        try:
            x = int(rect.get('x'))
            y = int(rect.get('y'))
            w = int(rect.get('width'))
            h = int(rect.get('height'))
            
            # Crop box is (left, upper, right, lower)
            box = (x, y, x + w, y + h)
            cropped_img = img.crop(box)
            
            output_filename = f"crop_{i+1:02d}.png"
            cropped_img.save(output_filename)
            print(f"Saved {output_filename} (x={x}, y={y}, w={w}, h={h})")
            
        except (ValueError, TypeError) as e:
            print(f"Skipping rect {i}: Invalid coordinates. Error: {e}")

if __name__ == "__main__":
    crop_images('layoutgrid001.svg', 'Placa_Base.png')
