#set page(width: 2380pt, height: 1650pt, margin: 40pt)

// Define a helper for images
#let img(path) = image(path, width: 100%, height: 100%)

#grid(
  columns: (1fr, 1fr, 1fr, 1fr, 1fr, 1fr),
  rows: (1fr, 1fr, 1fr, 1fr, 1fr, 1fr, 1fr),
  gutter: 40pt, // Matches the gap between SVG elements

  // --- Row 0 ---
  grid.cell(colspan: 2, img("crop_01.png")), // x=40, width=740
  grid.cell(colspan: 3, img("crop_02.png")), // x=820, width=1130
  grid.cell(rowspan: 7, img("crop_03.png")), // x=1990, height=1570 (Right sidebar)

  // --- Row 1 ---
  grid.cell(rowspan: 3, img("crop_04.png")), // x=40, height=650 (Left tall)
  grid.cell(img("crop_05.png")),             // x=430
  grid.cell(colspan: 2, img("crop_06.png")), // x=820, width=740
  grid.cell(img("crop_07.png")),             // x=1600

  // --- Row 2 ---
  grid.cell(colspan: 3, rowspan: 4, img("crop_08.png")), // x=430, height=880 (Center block)
  grid.cell(img("crop_09.png")),                         // x=1600

  // --- Row 3 ---
  grid.cell(rowspan: 3, img("crop_10.png")), // x=1600, height=650 (Right-mid tall)

  // --- Row 4 ---
  grid.cell(rowspan: 2, img("crop_11.png")), // x=40, height=420 (Bottom-left tall)

  // --- Row 6 ---
  grid.cell(img("crop_12.png")), // x=40
  grid.cell(img("crop_13.png")), // x=430
  grid.cell(img("crop_14.png")), // x=820
  grid.cell(img("crop_15.png")), // x=1210
  grid.cell(img("crop_16.png")), // x=1600
)