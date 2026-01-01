#set page(width: 2380pt, height: 1650pt, margin: 40pt)
#set text(fill: rgb("#1a3b8e"), size: 24pt, font: "Space Grotesk")

#let bg-color = rgb("#ffeebb")
#let card(body) = rect(width: 100%, height: 100%, fill: bg-color, inset: 24pt, radius: 10pt, body)
#let title-card(body) = rect(width: 100%, height: 100%, fill: white, inset: 24pt, radius: 10pt, align(center + horizon, text(size: 60pt, weight: "bold", body)))

#grid(
  columns: (1fr, 1fr, 1fr, 1fr, 1fr, 1fr),
  rows: (190pt, 190pt, 190pt, 190pt, 190pt, 190pt, 190pt),
  gutter: 40pt,

  grid.cell(colspan: 2, title-card("MOTHERBOARD")),
  grid.cell(colspan: 3, card([
    Motherboard (juga dikenal sebagai papan induk atau mainboard) adalah papan sirkuit cetak (PCB) utama dalam komputer umum dan sistem lain yang dapat diperluas. Ia menampung dan memungkinkan komunikasi antara banyak komponen elektronik penting dalam suatu sistem, seperti unit pemrosesan pusat (CPU) dan memori.
  ])),
  grid.cell(rowspan: 7, card([
    #text(weight: "bold", size: 30pt)[JENIS MOTHERBOARD]
    \ \
    #text(weight: "bold")[MOTHERBOARD AT] \
    Pada tahun 1984, motherboard AT (Advanced Technology) muncul dan digunakan hingga tahun 1995.
    \ \
    #text(weight: "bold")[MOTHERBOARD ATX] \
    Intel mengembangkan motherboard ATX (Advanced Technology eXtended). Ini adalah pelopor dalam penerapan koneksi eksternal.
    \ \
    #text(weight: "bold")[MOTHERBOARD ITX] \
    Pada tahun 2001, motherboard ITX (Integrated Technology eXtended) diperkenalkan.
  ])), // crop_03 (Sidebar)

  // --- Row 1 ---
  grid.cell(rowspan: 3, card([
    #text(weight: "bold", size: 30pt)[SLOT EKSPANSI PCIe]
    \ \
    Slot ekspansi PCIe adalah konektor pada motherboard yang memungkinkan penambahan kartu tambahan untuk meningkatkan kinerja PC.
    \ \
    Tersedia dalam berbagai ukuran (x1, x4, x8, dan x16).
  ])), // crop_04 (Left Tall)

  grid.cell(card([
    #text(weight: "bold", size: 30pt)[BIOS] \
    BIOS adalah urutan kode eksekusi yang disimpan dalam sebuah chip di motherboard.
  ])), // crop_05

  grid.cell(colspan: 2, block(width: 100%, height: 100%, radius: 10pt, clip: true, image("crop_06.png", width: 100%, height: 100%))), // crop_06 (Diagram Backpanel)
  
  grid.cell(card([
    #text(weight: "bold", size: 30pt)[PANEL BELAKANG] \
    Panel belakang (atau backplate) adalah area pada motherboard tempat konektor terkonsentrasi.
  ])), // crop_07

  // --- Row 2 ---
  grid.cell(colspan: 3, rowspan: 4, block(width: 100%, height: 100%, radius: 10pt, clip: true, image("crop_08.png", width: 100%, height: 100%))), // crop_08 (Main Diagram)
  
  grid.cell(card([
    #text(weight: "bold", size: 30pt)[(10) VRM] \
    Modul regulator tegangan adalah elemen yang bertugas mengatur stabilitas daya untuk pemrosesan.
  ])), // crop_09

  // --- Row 3 ---
  grid.cell(rowspan: 3, card([
    #text(weight: "bold", size: 30pt)[(9) SOKET / SOCKET] \
    Soket disolder ke motherboard sehingga memiliki koneksi listrik dengan sirkuit cetak. Di sinilah CPU yang sesuai dipasang.
    \ \
    Ada dua produsen utama: INTEL dan AMD.
  ])), // crop_10 (Right-mid tall)

  // --- Row 4 ---
  grid.cell(rowspan: 2, card([
    #text(weight: "bold", size: 30pt)[(3) KONEKTOR SATA] \
    Konektor SATA adalah antarmuka standar yang digunakan untuk menghubungkan perangkat penyimpanan seperti HARD DISK atau SSD.
  ])), // crop_11 (Bottom-left tall)
  
  // --- Row 6 ---
  grid.cell(card([
    #text(weight: "bold", size: 24pt)[(4) CHIPSET] \
    Merupakan kumpulan chip yang fundamental dalam komunikasi data.
  ])), // crop_12
  
  grid.cell(card([
    #text(weight: "bold", size: 24pt)[(5) BATERAI (CMOS)] \
    Menyuplai daya ke memori CMOS.
  ])), // crop_13
  
  grid.cell(card([
    #text(weight: "bold", size: 24pt)[(6) KONEKTOR M.2] \
    Antarmuka ringkas untuk perangkat internal.
  ])), // crop_14
  
  grid.cell(card([
    #text(weight: "bold", size: 24pt)[(7) ATX 24 PIN] \
    Konektor daya utama untuk motherboard.
  ])), // crop_15
  
  grid.cell(card([
    #text(weight: "bold", size: 24pt)[(8) SLOT DIMM] \
    Tempat kita memasang memori RAM.
  ])), // crop_16
)
