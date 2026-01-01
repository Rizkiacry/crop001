#set page(width: 2380pt, height: 1650pt, margin: 40pt)
#set text(fill: rgb("#1a3b8e"), size: 18pt, font: "Space Grotesk")

#let primary-color = rgb("#1a3b8e")

// Style for the circular number indicators
#let number-circle(num) = box(
  circle(radius: 16pt, fill: white, stroke: 2pt + primary-color, align(center + horizon, text(weight: "bold", size: 20pt, fill: primary-color, num)))
)

// Main content card style
#let content-block(number, title, body) = block(width: 100%, inset: (top: 5pt, bottom: 5pt), [
  #stack(dir: ltr, spacing: 10pt,
    if number != none { number-circle(number) },
    align(horizon, text(weight: "bold", size: 24pt, title))
  )
  #v(5pt)
  #text(size: 16pt, body)
])

// Sidebar sub-item style
#let sidebar-item(title, body) = block(width: 100%, inset: (bottom: 15pt), [
  #text(weight: "bold", size: 18pt, title) \
  #v(5pt)
  #text(size: 14pt, body)
])

#grid(
  columns: (20%, 45%, 20%, 2%, 13%), // Left, Center(Board), Right, Spacer, Sidebar
  rows: (auto, auto, 1fr, auto, auto),
  column-gutter: 15pt,
  row-gutter: 15pt,

  // --- Row 1: Header ---
  grid.cell(colspan: 2, align(left + horizon, text(size: 90pt, weight: "black", "LA PLACA MARE"))),
  grid.cell(colspan: 3, align(left + horizon, text(size: 18pt, [
    Una placa mare (també coneguda com a placa base o targeta mare, i motherboard en anglès) és la principal placa de circuit imprès (PCB) dels ordinadors d’ús general i altres sistemes ampliables. Alberga i permet la comunicació entre molts dels components electrònics crucials d’un sistema, com la unitat central de processament (CPU) i la memòria, i proporciona connectors per a altres perifèrics. Una placa base sol contenir subsistemes importants, com el processador central, els controladors d’entrada/sortida i memòria del joc de xips, connectors d’interfície i altres components integrats per a ús general.
  ]))),

  // --- Row 2: Top Center Area (BIOS, Panel text, Panel Image) ---
  // Left col (Empty placeholder for alignment or start of list)
  grid.cell(rowspan: 2, x: 0, y: 1, stack(spacing: 30pt,
    content-block("2", "RANURES D’EXPANSIÓ PCIe", [
      Les ranures d'expansió PCIe són uns connectors en la placa mare que permeten afegir targetes addicionals per a millorar el rendiment del PC. Existeixen en diferents mides (x1, x4, x8 i x16), indicant així el nombre de carrils de dades que tenen. A més carrils, major serà la capacitat de transferència de dades.
    ]),
    content-block("3", "CONNECTORS SATA", [
      Un connector SATA és una interfície estàndard utilitzada per connectar dispositius d'emmagatzematge. Aquests dispositius poden ser: DISC DUR, DISC SSD.
    ]),
    content-block("4", "JOC DE XIPS", [
      És un conjunt de xips que té un paper fonamental en la comunicació entre la CPU, la RAM, els discs durs i els perifèrics. Ve a ser el cervell que dirigeix les interaccions entre aquests components essencials.
    ])
  )),

  // Center Col Top: BIOS & Backpanel
  grid.cell(x: 1, y: 1, [
    #grid(
      columns: (40%, 60%),
      gutter: 10pt,
      content-block("1", "BIOS", [
        El BIOS és una seqüència de codis d'execució emmagatzemada en un xip de la placa mare. La seva funció principal és inicialitzar i verificar tots els components del sistema quan encens l'ordinador. Es troba en un xip de memòria de només lectura programable i esborrable (EPROM).
      ]),
      stack(dir: ttb, spacing: 10pt,
        align(right, image("crop_06.png", width: 90%)),
        content-block("11", "PANELL POSTERIOR", [
          El panell posterior (o backplate) és una zona de la placa mare on es concentren els connectors i sol acompanyar-se d'una zona metàl·lica dotada d'uns enganxaments que permeten travar-se amb la zona de la caixa prevista per a aquest panell en l'extrem esquerre de la placa.
        ])
      )
    )
  ]),

  // Right Col Top (Empty start of list)
  grid.cell(rowspan: 2, x: 2, y: 1, stack(spacing: 30pt,
    content-block("10", "VRM", [
      El mòdul regulador de tensió (del anglès voltage regulator module) és l'element que s'encarrega de regular la velocitat de les execucions que es donen tant en la CPU com en la resta de perifèrics.
    ]),
    content-block("9", "SÒCOL O SOCKET", [
      El sòcol va soldat sobre la placa mare de manera que té connexió elèctrica amb els circuits impresos. És aquí on s'encasta la CPU corresponent. És molt important que tots dos, sòcol i CPU, comparteixin la nomenclatura i siguin compatibles entre ells. Hi ha dos fabricants de CPU's principals: INTEL i AMD.
    ])
  )),

  // Sidebar (Spanning Rows 2-4)
  grid.cell(rowspan: 3, x: 4, y: 1, block(width: 100%, [
    #text(weight: "bold", size: 26pt, "TIPUS DE PLAQUES MARE")
    #v(20pt)
    #sidebar-item("PLAQUES BASE AT", [
      En 1984 van sorgir les plaques base AT (Advanced Technology), que es van utilitzar fins a 1995. Van ser les que van tenir un format més gran dins de la història del PC, ja que estaven dividides en dues parts. Només disposaven d'un únic connector extern per al teclat.
    ])
    #sidebar-item("PLAQUES BASE ATX", [
      Intel va desenvolupar les plaques mare ATX, sigles que corresponen a “Advanced Technology eXtended”. Les plaques ATX van ser pioneres en la implementació de connexions externes al costat d'un connector d'energia de 24 pins. Dins d'aquesta mateixa família, també trobem les Micro-ATX, les Mini ATX i les Flex-ATX.
    ])
    #sidebar-item("PLAQUES BASE ITX", [
      L'any 2001, es van introduir les plaques base ITX (Integrated Technology eXtended). En teoria, aquestes plaques tenien especificacions similars a les MicroATX d'Intel, però el seu disseny permetia la integració d'un major nombre de components.
    ])
  ])),

  // --- Row 3: Main Board Image (Center) ---
  grid.cell(x: 1, y: 2, align(center + top, image("crop_08.png", width: 100%))),

  // --- Row 4: Bottom Items ---
  grid.cell(x: 0, y: 3, content-block("5", "PILA (CMOS)", [
    És un component que subministra energia a la memòria CMOS d'una computadora per emmagatzemar les configuracions del sistema i el rellotge en temps real.
  ])),
  
  grid.cell(x: 1, y: 3, [
    #grid(
      columns: (1fr, 1fr),
      gutter: 20pt,
      content-block("6", "CONNECTOR M.2", [
        És una interfície compacta i versàtil utilitzada per connectar dispositius interns a les computadores. Aquesta interfície va reemplaçar l'antic estàndard mSATA.
      ]),
      content-block("7", "CONNECTOR ATX DE 24 PINS", [
        Aquest és el connector principal per a la placa base. Actualment, sol ser un connector únic de 24 pins, però en alguns casos es combina un connector de 20 pins amb un extra de 4 pins.
      ])
    )
  ]),

  grid.cell(x: 2, y: 3, content-block("8", "RANURES DIMM", [
    En aquestes ranures DIMM és on connectem la memòria RAM. La memòria RAM és una memòria ràpida i volàtil que emmagatzema temporalment dades i programes utilitzats per la CPU.
  ])),

  // --- Row 5: Footer ---
  grid.cell(x: 0, y: 4, colspan: 5, [
    #line(length: 100%, stroke: 1pt + primary-color)
    #v(10pt)
    #text(size: 12pt, weight: "bold", "FONTS CONSULTADES:") \
    #text(size: 12pt, "ca.wikipedia.org, pccomponentes.com, profesionalreview.com, hp.com, asus.com, howstuffworks.com.")
  ])
)
