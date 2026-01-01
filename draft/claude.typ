#import "@preview/cetz:0.2.2": canvas, draw

#set page(width: 16cm, height: 12cm, margin: 0.5cm)

#canvas({
  import draw: *
  
  // Define variables
  let cap-positions = ((2, 3), (2.5, 3), (3, 3), (7.5, 2), (8, 2), (8.5, 2))
  let holes = ((0.5, 0.5), (0.5, 7.5), (11.5, 0.5), (11.5, 7.5))
  let callouts = (
    ((0.3, 7.8), "1"),
    ((2, 7.8), "2"),
    ((9.5, 7.8), "3"),
    ((3.5, 5.5), "4"),
    ((8.5, 5), "5"),
    ((6, 0.5), "6"),
    ((0.5, 0.2), "7"),
    ((11.5, 0.2), "8"),
    ((9.5, 3), "9"),
    ((7, 6.5), "10"),
  )
  
  (
    // Main motherboard PCB
    rect((0, 0), (12, 8), 
      fill: rgb("#F4D68A"), 
      stroke: rgb("#4A90E2") + 2pt,
      radius: 0.3
    ),
    
    // CPU Socket (center)
    rect((5, 3.5), (7, 5.5), 
      fill: white,
      stroke: rgb("#4A90E2") + 1.5pt
    ),
    // Diagonal lines for CPU
    ..range(0, 10).map(i => 
      line((5 + i*0.2, 3.5), (5 + i*0.2 + 0.5, 4), stroke: rgb("#4A90E2") + 0.5pt)
    ),
    content((6, 4.5), [CPU], size: 10pt),
    
    // RAM slots (right side)
    ..range(0, 4).map(i => 
      rect((5.5, 6 + i*0.3), (8, 6.2 + i*0.3), 
        fill: rgb("#6B9BD1"),
        stroke: rgb("#4A90E2") + 1pt
      )
    ),
    
    // PCIe slots (bottom)
    ..range(0, 5).map(i => 
      rect((0.5 + i*0.5, 0.3), (0.9 + i*0.5, 2.5), 
        fill: rgb("#6B9BD1"),
        stroke: rgb("#4A90E2") + 1pt
      )
    ),
    
    // Chipset (below CPU)
    rect((5.5, 1.5), (6.5, 2.5),
      fill: rgb("#6B9BD1"),
      stroke: rgb("#4A90E2") + 1.5pt
    ),
    content((6, 2), [PCH], size: 8pt),
    
    // Power connectors (top left)
    circle((1, 7), radius: 0.3, fill: rgb("#6B9BD1"), stroke: rgb("#4A90E2") + 1pt),
    circle((1, 6.3), radius: 0.3, fill: rgb("#6B9BD1"), stroke: rgb("#4A90E2") + 1pt),
    circle((1, 5.6), radius: 0.3, fill: rgb("#6B9BD1"), stroke: rgb("#4A90E2") + 1pt),
    
    // Back I/O panel (top)
    rect((4, 7.5), (9, 8), 
      fill: rgb("#F4D68A"),
      stroke: rgb("#4A90E2") + 2pt
    ),
    // I/O ports
    ..range(0, 8).map(i => 
      rect((4.2 + i*0.6, 7.6), (4.4 + i*0.6, 7.9),
        fill: rgb("#6B9BD1"),
        stroke: rgb("#4A90E2") + 0.5pt
      )
    ),
    
    // SATA connectors (right middle)
    ..range(0, 6).map(i => 
      rect((8.5, 3.5 + i*0.3), (9, 3.7 + i*0.3),
        fill: rgb("#6B9BD1"),
        stroke: rgb("#4A90E2") + 1pt
      )
    ),
    
    // M.2 slots (top right)
    rect((9.5, 6.5), (11.5, 7),
      fill: rgb("#6B9BD1"),
      stroke: rgb("#4A90E2") + 1pt
    ),
    rect((9.5, 5.8), (11.5, 6.3),
      fill: rgb("#6B9BD1"),
      stroke: rgb("#4A90E2") + 1pt
    ),
    
    // 24-pin ATX connector (top right edge)
    rect((9, 7.2), (9.5, 8),
      fill: rgb("#6B9BD1"),
      stroke: rgb("#4A90E2") + 1.5pt
    ),
    
    // CMOS battery (left side)
    circle((1.5, 4.5), radius: 0.35, 
      fill: white,
      stroke: rgb("#4A90E2") + 1.5pt
    ),
    
    // VRM heatsinks (top left of CPU)
    rect((3, 6), (4.5, 7), 
      fill: rgb("#6B9BD1"),
      stroke: rgb("#4A90E2") + 1pt
    ),
    ..range(0, 5).map(i => 
      line((3.2 + i*0.3, 6), (3.2 + i*0.3, 7), stroke: white + 0.5pt)
    ),
    
    // Capacitors (various locations)
    ..cap-positions.map(pos => 
      rect(pos, (pos.at(0) + 0.15, pos.at(1) + 0.5),
        fill: rgb("#6B9BD1"),
        stroke: rgb("#4A90E2") + 0.5pt
      )
    ),
    
    // Mounting holes (corners)
    ..holes.map(hole => 
      circle(hole, radius: 0.15, 
        fill: white,
        stroke: rgb("#4A90E2") + 1pt
      )
    ),
    
    // Numbered callouts (blue circles with numbers)
    ..callouts.map(item => (
      circle(item.at(0), radius: 0.25, 
        fill: rgb("#4A90E2"),
        stroke: white + 1.5pt
      ),
      content(item.at(0), text(fill: white, size: 8pt, item.at(1)))
    )),
    
    // Smaller component diagrams on the side (right)
    // Intel CPU diagram
    rect((13, 5.5), (14.5, 6.5),
      stroke: rgb("#4A90E2") + 1pt
    ),
    content((13.75, 6.3), [INTEL], size: 6pt),
    rect((13.1, 5.6), (14.4, 6.3), stroke: rgb("#6B9BD1") + 0.5pt),
    
    // AMD CPU diagram
    rect((13, 3.5), (14.5, 4.5),
      stroke: rgb("#4A90E2") + 1pt
    ),
    content((13.75, 4.3), [AMD], size: 6pt),
    rect((13.1, 3.6), (14.4, 4.3), stroke: rgb("#6B9BD1") + 0.5pt),
  )
})

#align(center)[
  #text(size: 14pt, weight: "bold")[Computer Motherboard Layout]
]