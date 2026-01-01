#import "@preview/cetz:0.3.1": canvas, draw

// --- 1. Define the Palette ---
// These colors match your image style
#let c-board = rgb("#fcebc5") // The beige board background
#let c-line  = rgb("#4878d0") // The blueprint blue outline
#let c-white = rgb("#ffffff") // White highlights
#let c-fill  = rgb("#aecbf7") // Light blue fills for slots

// --- 2. Component Helpers ---
// We create functions for repetitive parts to keep code clean

// A generic connector/slot
#let component(pos, width, height, label: none) = {
  (
    draw.rect(
        pos, 
        (pos.at(0) + width, pos.at(1) + height), 
        fill: c-white, 
        stroke: (paint: c-line, thickness: 1.5pt),
        radius: 0.1
    ),
    if label != none {
        draw.content((pos.at(0) + width/2, pos.at(1) + height/2), text(fill: c-line, size: 6pt, label))
    }
  )
}

// The RAM Slots (Vertical)
#let ram-bank(x, y) = {
  range(4).map(i => {
    let offset = i * 0.4
    (
        draw.rect(
        (x + offset, y), (x + offset + 0.25, y + 4), 
        fill: c-fill, stroke: (paint: c-line, thickness: 1pt)
        ),
        // The little latch
        draw.rect((x + offset - 0.05, y + 3.8), (x + offset + 0.3, y + 4.1), fill: c-white, stroke: c-line),
        draw.rect((x + offset - 0.05, y - 0.1), (x + offset + 0.3, y + 0.2), fill: c-white, stroke: c-line)
    )
  })
}

// The CPU Socket
#let cpu-socket(x, y) = {
  (
      // Outer frame
      draw.rect((x, y), (x + 3, y + 3), fill: c-white, stroke: (paint: c-line, thickness: 1.5pt), radius: 0.2),
      // Inner socket
      draw.rect((x + 0.3, y + 0.3), (x + 2.7, y + 2.7), fill: c-white, stroke: (paint: c-line, thickness: 0.5pt)),
      // The grid lines inside
      range(1, 6).map(i => 
        draw.line((x + 0.5, y + 0.5 + i*0.3), (x + 2.5, y + 0.5 + i*0.3), stroke: (paint: c-line, thickness: 0.5pt))
      ),
      // The lever
      draw.line((x + 2.8, y + 0.2), (x + 2.8, y + 3.2), stroke: (paint: c-line, thickness: 1.5pt)),
      draw.circle((x + 2.8, y + 0.2), radius: 0.1, fill: c-white, stroke: c-line)
  )
}

// Numbered Bubble Label
#let bubble(x, y, num) = {
  (
      draw.circle((x, y), radius: 0.25, fill: c-fill, stroke: c-line),
      draw.content((x, y), text(fill: c-line, weight: "bold", size: 8pt, str(num)))
  )
}

// --- 3. The Main Drawing ---
#set page(width: auto, height: auto, margin: 1cm)

#canvas(length: 1cm, {
  (
    // A. Draw the PCB Base
    // Using a simplified shape (rectangle with rounded corners)
    draw.rect(
        (0, 0), (16, 12), 
        fill: c-board, 
        stroke: (paint: c-line, thickness: 2pt),
        radius: 0.5
    ),

    // B. Draw Rear I/O (Top Left)
    draw.rect((-0.5, 8), (2, 11.5), fill: c-fill, stroke: c-line), // The tower block
    component((0.2, 8.5), 1.5, 1, label: "LAN"),
    component((0.2, 10), 0.5, 1, label: "USB"),
    
    // C. Draw CPU Area
    cpu-socket(6, 6),
    
    // D. Draw RAM Slots
    ram-bank(10, 5.5),
    
    // E. PCIe Slots (Horizontal)
    // Slot 1 (x16)
    draw.rect((2, 4), (9, 4.5), fill: c-fill, stroke: c-line),
    draw.rect((8.5, 3.9), (9, 4.6), fill: c-white, stroke: c-line), // Latch
    // Slot 2 (x1)
    draw.rect((2, 3), (4, 3.3), fill: c-white, stroke: c-line),
    
    // F. Southbridge / Chipset Heatsink
    draw.circle((11, 3), radius: 1, fill: c-white, stroke: (paint: c-line, thickness: 1.5pt)),
    draw.circle((11, 3), radius: 0.7, fill: c-fill, stroke: none),
    
    // G. Capacitors (The little circles)
    (5, 5.5, 6, 9.5, 10).map(x => 
        draw.circle((x, 9.5), radius: 0.15, fill: c-white, stroke: c-line)
    ),

    // H. Labels (The numbered circles)
    bubble(4, 9, 1),
    bubble(8, 7, 9),
    bubble(12, 4, 4),
  )
})