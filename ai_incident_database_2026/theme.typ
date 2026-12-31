// 2026 Global AI Incident Chronicle — Prestige Broadsheet Newspaper Design System v3.0
// Inspired by The New York Times, Financial Times, The Economist & WSJ Data Journalism.
// Static installed Windows fonts exclusively (zero Typst 0.14.2 warnings).

#let font-headline = "Libertinus Serif"
#let font-display  = "Bebas Neue"
#let font-body     = "Caladea"
#let font-sans     = "Segoe UI"
#let font-mono     = "Consolas"

// ── Archival Newsprint & Classic Print Spot-Color Palette ───────────────────
#let c-paper       = rgb("#FAF7F0")   // Warm archival broadsheet newsprint
#let c-parchment   = rgb("#F1EBDD")   // Sidebar / factfile news stock
#let c-salmon      = rgb("#F5E8DE")   // Subtle Financial Times feature tint
#let c-white       = rgb("#FFFFFF")

#let c-ink         = rgb("#141210")   // Deep press carbon ink
#let c-charcoal    = rgb("#2F2A25")   // Secondary editorial ink
#let c-muted       = rgb("#686056")   // Folio / caption ink
#let c-soft        = rgb("#948B7E")   // Light metadata ink
#let c-rule        = rgb("#CFC6B6")   // Fine column / row hairline
#let c-rule-lt     = rgb("#E0D9CA")   // Soft subtle divider

// Classic Print Spot Colors (Severity & Editorial Accents)
#let c-crimson     = rgb("#9B1C1C")   // Press Crimson (Critical)
#let c-crimson-bg  = rgb("#F7E9E7")
#let c-crimson-bd  = rgb("#DDBBB6")

#let c-ochre       = rgb("#A65E14")   // FT Amber / Ochre (High)
#let c-ochre-bg    = rgb("#F7EFE2")
#let c-ochre-bd    = rgb("#DFC5A0")

#let c-navy        = rgb("#163F6B")   // Broadsheet Ink Blue (Medium / Links)
#let c-navy-bg     = rgb("#E7EEF5")
#let c-navy-bd     = rgb("#B6C8DC")

#let c-forest      = rgb("#1E5A3A")   // Botanical Print Green (Low / Lessons)
#let c-forest-bg   = rgb("#E7F1EB")
#let c-forest-bd   = rgb("#B5D1BF")

#let c-plum        = rgb("#5D2677")
#let c-teal        = rgb("#155E5A")

// ── Lookup Helpers ──────────────────────────────────────────────────────────
#let sev-colors(sev) = {
  if sev == "Critical" {
    (fg: c-crimson, bg: c-crimson-bg, bd: c-crimson-bd, lvl: 4)
  } else if sev == "High" {
    (fg: c-ochre, bg: c-ochre-bg, bd: c-ochre-bd, lvl: 3)
  } else if sev == "Medium" {
    (fg: c-navy, bg: c-navy-bg, bd: c-navy-bd, lvl: 2)
  } else {
    (fg: c-forest, bg: c-forest-bg, bd: c-forest-bd, lvl: 1)
  }
}

#let status-colors(ev) = {
  if ev.starts-with("Verified") {
    (fg: c-teal, bg: rgb("#E6F2F1"), bd: rgb("#B2D5D2"))
  } else if ev.starts-with("Ongoing") {
    (fg: c-plum, bg: rgb("#F0E9F5"), bd: rgb("#CBB6DB"))
  } else if ev.starts-with("Allegation") or ev.starts-with("Preliminary") {
    (fg: rgb("#9A3412"), bg: rgb("#F7EAE2"), bd: rgb("#DFBCAA"))
  } else {
    (fg: c-navy, bg: c-navy-bg, bd: c-navy-bd)
  }
}

// ── Broadsheet Rules & Typographic Ornaments ────────────────────────────────
#let double-rule(top-w: 1.6pt, bot-w: 0.5pt, gap-h: 1.8pt, col: c-ink) = {
  block(width: 100%, above: 0pt, below: 0pt)[
    #line(length: 100%, stroke: top-w + col)
    #v(gap-h)
    #line(length: 100%, stroke: bot-w + col)
  ]
}

#let stamp(txt, fg, bg, bd, sz: 5.1pt) = {
  box(
    fill: bg,
    stroke: 0.55pt + bd,
    inset: (x: 4pt, y: 1.5pt),
    text(font: font-sans, size: sz, weight: "bold", fill: fg, tracking: 0.07em, txt)
  )
}

#let sev-dot(sev, sz: 4.6pt) = {
  let sc = sev-colors(sev)
  box(width: sz, height: sz, radius: 10pt, fill: sc.fg)
}

#let sev-pips(sev, w: 9pt, ht: 3.2pt) = {
  let sc = sev-colors(sev)
  grid(
    columns: (w, w, w, w),
    gutter: 2pt,
    ..range(1, 5).map(i => {
      let col = if i <= sc.lvl { sc.fg } else { c-rule }
      box(width: w, height: ht, fill: col)
    })
  )
}

// Classic Broadsheet Press-Ink Initial Cap Block
#let dropcap-para(body-txt, cap-col: c-crimson, sz: 8.15pt, leading-val: 0.46em) = {
  let first = body-txt.slice(0, 1)
  let rest  = body-txt.slice(1)
  grid(
    columns: (auto, 1fr),
    gutter: 5pt,
    align: top,
    box(
      width: 9mm, height: 9mm,
      fill: cap-col,
      inset: 0pt,
      align(center + horizon, text(font: font-headline, size: 20pt, weight: "bold", fill: c-white, first))
    ),
    [
      #set par(leading: leading-val, justify: true)
      #text(font: font-body, size: sz, fill: c-ink, rest)
    ]
  )
}

// Classic Broadsheet Section Opener (Masthead Rule Style)
#let section-banner(num, deck-kicker, title-txt, subtitle-txt: none) = {
  block(width: 100%, below: 7pt, breakable: false)[
    #double-rule(top-w: 1.8pt, bot-w: 0.5pt, gap-h: 1.8pt)
    #v(3pt)
    #grid(
      columns: (auto, 1fr, auto),
      align: horizon,
      text(font: font-sans, size: 5.7pt, weight: "bold", fill: c-crimson, tracking: 0.14em, "SECTION " + num),
      align(center, text(font: font-sans, size: 5.6pt, weight: "bold", fill: c-muted, tracking: 0.14em, upper(deck-kicker))),
      text(font: font-mono, size: 5.5pt, fill: c-soft, "2026 ANNUAL EDITION")
    )
    #v(3pt)
    #text(font: font-headline, size: 23.5pt, weight: "bold", fill: c-ink, tracking: -0.01em, title-txt)
    #if subtitle-txt != none {
      v(1.5pt)
      set par(leading: 0.44em)
      text(font: font-headline, size: 9.2pt, style: "italic", fill: c-charcoal, subtitle-txt)
    }
    #v(4pt)
    #line(length: 100%, stroke: 0.6pt + c-rule)
  ]
}

// ── Native Vector Newspaper Spot Illustrations (11 Category Ink Vignettes!) ──
#let category-vignette(cat, col) = {
  let ink = col
  let bg  = c-white
  let w   = 100%
  let box-h = 19mm

  block(
    width: w, height: box-h,
    fill: bg,
    stroke: (top: 1.2pt + ink, bottom: 0.6pt + c-rule, left: 0.4pt + c-rule, right: 0.4pt + c-rule),
    inset: 4pt,
    breakable: false,
  )[
    #if cat.starts-with("Cyber") {
      // Network Shield + Matrix Nodes
      place(center + horizon, dx: -14mm, circle(radius: 7pt, stroke: 0.7pt + ink, fill: ink.transparentize(88%)))
      place(center + horizon, dx: -14mm, circle(radius: 2.2pt, fill: ink))
      place(center + horizon, dx: 0mm, rect(width: 11mm, height: 11mm, stroke: 1.1pt + ink, radius: (bottom: 5mm), fill: ink.transparentize(90%)))
      place(center + horizon, dx: 0mm, line(start: (-3.2mm, 0mm), end: (3.2mm, 0mm), stroke: 0.8pt + ink))
      place(center + horizon, dx: 0mm, line(start: (0mm, -3.2mm), end: (0mm, 3.2mm), stroke: 0.8pt + ink))
      place(center + horizon, dx: 14mm, circle(radius: 7pt, stroke: 0.7pt + ink, fill: ink.transparentize(88%)))
      place(center + horizon, dx: 14mm, circle(radius: 2.2pt, fill: ink))
      place(center + horizon, dx: -7.5mm, line(start: (-4mm, 0mm), end: (2mm, 0mm), stroke: (paint: ink, thickness: 0.7pt, dash: "dashed")))
      place(center + horizon, dx: 7.5mm, line(start: (-2mm, 0mm), end: (4mm, 0mm), stroke: (paint: ink, thickness: 0.7pt, dash: "dashed")))
    } else if cat.starts-with("Autonomous") {
      // Swarm Breakout Concentric Boundary + Escaping Vector Nodes
      place(center + horizon, rect(width: 18mm, height: 11mm, stroke: (paint: ink, thickness: 0.85pt, dash: "dashed"), fill: ink.transparentize(92%)))
      place(center + horizon, dx: -4mm, dy: -1mm, circle(radius: 2.4pt, fill: ink))
      place(center + horizon, dx: 2mm, dy: 2mm, circle(radius: 2.2pt, fill: ink))
      place(center + horizon, dx: -1mm, dy: 3mm, circle(radius: 1.8pt, fill: c-charcoal))
      place(center + horizon, dx: 11mm, dy: -3mm, circle(radius: 3.1pt, fill: c-crimson))
      place(center + horizon, dx: 15mm, dy: 2mm, circle(radius: 2.3pt, fill: ink))
      place(center + horizon, line(start: (2mm, 2mm), end: (10.5mm, -2.8mm), stroke: 0.85pt + c-crimson))
      place(center + horizon, line(start: (-4mm, -1mm), end: (14mm, 2mm), stroke: (paint: ink, thickness: 0.55pt, dash: "dotted")))
    } else if cat.starts-with("Misinformation") {
      // Broadcast Signal Waveform & Split Frame
      for i in range(-6, 7) {
        let hh = if calc.rem(calc.abs(i), 3) == 0 { 10mm } else if calc.rem(calc.abs(i), 2) == 0 { 6.5mm } else { 3.5mm }
        place(center + horizon, dx: i * 2.5mm, rect(width: 1.2mm, height: hh, fill: if calc.abs(i) <= 2 { ink } else { ink.transparentize(45%) }))
      }
      place(center + horizon, line(start: (-18mm, 0mm), end: (18mm, 0mm), stroke: 0.45pt + c-ink))
    } else if cat.starts-with("Legal") {
      // Classical Courthouse Pediment & Columns
      place(center + horizon, dy: -5mm, polygon(fill: ink.transparentize(85%), stroke: 0.9pt + ink, (-13mm, 2mm), (0mm, -3mm), (13mm, 2mm)))
      for cx in (-9mm, -3mm, 3mm, 9mm) {
        place(center + horizon, dx: cx, dy: 0.5mm, rect(width: 2.1mm, height: 7.5mm, fill: ink))
      }
      place(center + horizon, dy: 5.5mm, rect(width: 27mm, height: 1.4mm, fill: c-ink))
    } else if cat.starts-with("Privacy") {
      // Vault Aperture & Keyhole Ring
      place(center + horizon, circle(radius: 7.2mm, stroke: 1.2pt + ink, fill: ink.transparentize(90%)))
      place(center + horizon, circle(radius: 4.5mm, stroke: (paint: ink, thickness: 0.7pt, dash: "dashed")))
      place(center + horizon, dy: -0.8mm, circle(radius: 1.8mm, fill: ink))
      place(center + horizon, dy: 2.2mm, rect(width: 1.5mm, height: 3.4mm, fill: ink))
      for ang in (-14mm, 14mm) {
        place(center + horizon, dx: ang, line(start: (-3mm, 0mm), end: (3mm, 0mm), stroke: 0.6pt + c-rule))
      }
    } else if cat.starts-with("Safety") {
      // Autonomous Roadway Lanes & Hazard Triangle
      place(center + horizon, line(start: (-18mm, -4mm), end: (18mm, -4mm), stroke: 0.8pt + c-ink))
      place(center + horizon, line(start: (-18mm, 4mm), end: (18mm, 4mm), stroke: 0.8pt + c-ink))
      place(center + horizon, line(start: (-18mm, 0mm), end: (18mm, 0mm), stroke: (paint: c-muted, thickness: 0.6pt, dash: "dashed")))
      place(center + horizon, dx: -7mm, rect(width: 9mm, height: 4.2mm, radius: 1pt, fill: ink))
      place(center + horizon, dx: 9mm, polygon(fill: c-crimson.transparentize(78%), stroke: 1pt + c-crimson, (-3.6mm, 3.2mm), (0mm, -3.6mm), (3.6mm, 3.2mm)))
      place(center + horizon, dx: 9mm, dy: 0.8mm, text(font: font-mono, size: 5pt, weight: "bold", fill: c-crimson, "!"))
    } else if cat.starts-with("Healthcare") {
      // Clinical ECG Pulse Tracing Dropping Flat
      place(center + horizon, polygon(stroke: 1.1pt + ink, fill: none,
        (-17mm, 0mm), (-10mm, 0mm), (-8mm, -5mm), (-5.5mm, 5.5mm), (-3mm, -2mm), (-1mm, 0mm), (5mm, 0mm), (7mm, 3mm), (9mm, 1.5mm), (17mm, 1.5mm)
      ))
      place(center + horizon, dx: 9mm, dy: 1.5mm, circle(radius: 2.2pt, fill: c-crimson))
    } else if cat.starts-with("Hallucination") {
      // Document Lines + Question Lens
      for ly in (-4mm, -1.5mm, 1mm, 3.5mm) {
        place(center + horizon, dx: -5mm, dy: ly, line(start: (-9mm, 0mm), end: (6mm, 0mm), stroke: 0.7pt + c-muted))
      }
      place(center + horizon, dx: 7mm, dy: -0.5mm, circle(radius: 4.8mm, stroke: 1.1pt + ink, fill: bg))
      place(center + horizon, dx: 7mm, dy: -0.5mm, text(font: font-headline, size: 7.5pt, weight: "bold", fill: ink, "?"))
      place(center + horizon, dx: 11.5mm, dy: 4mm, line(start: (-1.5mm, -1.5mm), end: (2.5mm, 2.5mm), stroke: 1.2pt + ink))
    } else if cat.starts-with("Bias") {
      // Tilted Balance Scale
      place(center + horizon, dy: 4.5mm, line(start: (-9mm, 0mm), end: (9mm, 0mm), stroke: 1pt + c-ink))
      place(center + horizon, dy: -0.5mm, line(start: (0mm, -5mm), end: (0mm, 5mm), stroke: 1pt + c-ink))
      place(center + horizon, dy: -3mm, line(start: (-11mm, -1.8mm), end: (11mm, 2.2mm), stroke: 1.2pt + ink))
      place(center + horizon, dx: -11mm, dy: -1.8mm, rect(width: 6mm, height: 1.8mm, fill: ink))
      place(center + horizon, dx: 11mm, dy: 2.2mm, rect(width: 6mm, height: 1.8mm, fill: c-crimson))
    } else if cat.starts-with("Corporate") {
      // Sovereign Pillar / Policy Grid
      place(center + horizon, dy: -4mm, rect(width: 24mm, height: 2mm, fill: ink))
      for bx in (-9mm, -3mm, 3mm, 9mm) {
        place(center + horizon, dx: bx, dy: 0.5mm, rect(width: 3.6mm, height: 5.5mm, fill: ink.transparentize(70%), stroke: 0.6pt + ink))
      }
      place(center + horizon, dy: 4.5mm, rect(width: 24mm, height: 1.2mm, fill: c-ink))
    } else {
      // Copyright / IP Seal Stamp
      place(center + horizon, circle(radius: 6.8mm, stroke: 1.3pt + ink, fill: ink.transparentize(90%)))
      place(center + horizon, text(font: font-headline, size: 11pt, weight: "bold", fill: ink, "©"))
      place(center + horizon, dx: -12mm, line(start: (-4mm, 0mm), end: (4mm, 0mm), stroke: 0.6pt + c-rule))
      place(center + horizon, dx: 12mm, line(start: (-4mm, 0mm), end: (4mm, 0mm), stroke: 0.6pt + c-rule))
    }
    #place(bottom + left, dx: 0pt, dy: 1pt, text(font: font-mono, size: 4.2pt, fill: c-soft, tracking: 0.1em, "VECTOR SCHEMATIC · " + upper(cat.split(" ").at(0).replace(",", ""))))
  ]
}

// ── Broadsheet Data Charts (FT / WSJ / Economist Aesthetic) ─────────────────
#let hbar-chart(rows, max-val: none, label-w: 52mm, row-h: 11pt, gap-v: 3.2pt) = {
  let mx = if max-val == none { calc.max(..rows.map(r => r.val), 1) } else { max-val }
  block(width: 100%)[
    #for r in rows {
      let col = if "color" in r { r.color } else { c-navy }
      let frac = calc.max(0.015, r.val / mx)
      grid(
        columns: (label-w, 1fr, 23mm),
        gutter: 6pt,
        align: horizon,
        text(font: font-sans, size: 6.7pt, weight: "semibold", fill: c-ink, r.label),
        box(width: 100%, height: row-h, fill: c-parchment)[
          #place(left + horizon, dx: 25%, line(start: (0pt, -row-h / 2), end: (0pt, row-h / 2), stroke: 0.35pt + c-paper))
          #place(left + horizon, dx: 50%, line(start: (0pt, -row-h / 2), end: (0pt, row-h / 2), stroke: 0.35pt + c-paper))
          #place(left + horizon, dx: 75%, line(start: (0pt, -row-h / 2), end: (0pt, row-h / 2), stroke: 0.35pt + c-paper))
          #place(left + horizon, box(width: frac * 100%, height: row-h, fill: col))
        ],
        align(right, text(font: font-mono, size: 6.7pt, weight: "bold", fill: c-ink)[
          #str(r.val) #text(fill: c-muted, size: 5.7pt, weight: "regular", "(" + r.sub + ")")
        ])
      )
      v(gap-v)
    }
  ]
}

#let vbar-chart(items, max-val: none, chart-h: 32mm, mean-val: none) = {
  let mx = if max-val == none { calc.max(..items.map(it => it.val), 1) } else { max-val }
  block(
    width: 100%,
    fill: c-white,
    stroke: (top: 1.5pt + c-ink, bottom: 0.7pt + c-ink),
    inset: (x: 10pt, y: 7pt),
  )[
    #box(width: 100%, height: chart-h + 18mm)[
      #for frac in (0.25, 0.5, 0.75, 1.0) {
        let gy = chart-h * (1 - frac) + 7.5mm
        place(top + left, dy: gy, line(length: 100%, stroke: 0.35pt + c-rule-lt))
      }
      #if mean-val != none {
        let my = chart-h * (1 - mean-val / mx) + 7.5mm
        place(top + left, dy: my, line(length: 100%, stroke: (paint: c-crimson, thickness: 0.8pt, dash: "dashed")))
        place(top + left, dy: my - 3.6mm, dx: 0.5mm, box(fill: c-white, inset: (x: 2pt, y: 0.5pt))[
          #text(font: font-mono, size: 5.1pt, weight: "bold", fill: c-crimson, "MEAN " + str(mean-val) + " / MO")
        ])
      }
      #place(bottom + left, dy: -1.5mm, block(width: 100%)[
        #grid(
          columns: (1fr,) * items.len(),
          gutter: 5pt,
          align: bottom + center,
          ..items.map(it => {
            let bh = calc.max(2.5mm, (it.val / mx) * chart-h)
            let col = if "color" in it { it.color } else { c-navy }
            block(width: 100%)[
              #align(center)[
                #text(font: font-mono, size: 6.5pt, weight: "bold", fill: c-ink, str(it.val))
                #v(1.8pt)
                #box(width: 68%, height: bh, fill: col)
                #v(2.2pt)
                #line(length: 100%, stroke: 0.7pt + c-ink)
                #v(2pt)
                #text(font: font-sans, size: 5.8pt, weight: "bold", fill: c-charcoal, tracking: 0.05em, it.label)
              ]
            ]
          })
        )
      ])
    ]
  ]
}

// ── Broadsheet News Sub-Field Helper ────────────────────────────────────────
#let news-sub(num, lbl, body-txt, accent: c-ink, sz: 7.45pt, leading-val: 0.44em) = {
  block(width: 100%, breakable: false)[
    #line(length: 100%, stroke: 1.1pt + accent)
    #v(2.5pt)
    #text(font: font-sans, size: 5.3pt, weight: "bold", fill: accent, tracking: 0.09em)[#num · #upper(lbl)]
    #v(2pt)
    #set par(leading: leading-val, justify: true)
    #text(font: font-body, size: sz, fill: c-ink, body-txt)
  ]
}

// ── SIGNATURE 1-PAGE BROADSHEET NEWSPAPER INCIDENT DOSSIER (ALL 18 FIELDS) ──
#let incident-page(inc, idx-num, total-num) = {
  let sc = sev-colors(inc.severity)
  let ec = status-colors(inc.evidence)
  let code-short = inc.id.replace("INC-2026-", "")

  page(
    paper: "a4",
    margin: (top: 10.5mm, bottom: 10mm, left: 12.5mm, right: 11mm),
    fill: c-paper,
    background: [
      // Narrow classic broadsheet press-color edge strip
      #place(top + left, rect(width: 3.0mm, height: 297mm, fill: sc.fg))
      #place(top + left, dx: 3.0mm, rect(width: 0.4pt, height: 297mm, fill: c-ink))
      #place(top + left, dx: 0.25mm, dy: 28mm, rotate(-90deg, origin: top + left, reflow: false)[
        #text(font: font-mono, size: 4.3pt, weight: "bold", fill: c-white.transparentize(15%), tracking: 0.14em)[
          #inc.id · #upper(inc.severity) · #upper(inc.month.slice(0, 3)) 2026
        ]
      ])
    ],
    header: [
      #grid(
        columns: (1fr, auto, 1fr),
        align: horizon,
        text(font: font-headline, size: 6.8pt, weight: "bold", fill: c-ink, "The AI Incident Chronicle"),
        text(font: font-mono, size: 5.2pt, fill: c-muted, tracking: 0.1em, "SECTION IV · DOSSIER " + code-short + " OF " + str(total-num)),
        align(right, text(font: font-sans, size: 5.3pt, weight: "bold", fill: sc.fg, tracking: 0.08em, upper(inc.month) + " 2026"))
      )
      #v(2pt)
      #double-rule(top-w: 1.2pt, bot-w: 0.4pt, gap-h: 1.4pt)
    ],
    footer: [
      #line(length: 100%, stroke: 0.7pt + c-ink)
      #v(2.2pt)
      #grid(
        columns: (1fr, auto, 1fr),
        align: horizon,
        text(font: font-mono, size: 5.4pt, fill: c-muted)[#inc.id · #upper(inc.region)],
        text(font: font-headline, size: 5.8pt, style: "italic", fill: c-muted, "2026 Annual Broadsheet Edition"),
        align(right, text(font: font-mono, size: 5.8pt, weight: "bold", fill: c-ink)[#context [PAGE #counter(page).display("1 of 1", both: true)]])
      )
    ]
  )[
    // ── BROADSHEET STORY OPENER (Fields 01, 05, 06) ────────────────────────
    #block(width: 100%, breakable: false)[
      #grid(
        columns: (auto, auto, 1fr, auto),
        gutter: 6pt,
        align: horizon,
        stamp(inc.id, c-white, sc.fg, sc.fg, sz: 5.4pt),
        stamp(upper(inc.evidence), ec.fg, ec.bg, ec.bd, sz: 4.9pt),
        text(font: font-sans, size: 5.7pt, weight: "bold", fill: sc.fg, tracking: 0.1em, upper(inc.category)),
        text(font: font-sans, size: 5.3pt, fill: c-muted, "FILED · " + upper(inc.month) + " 2026")
      )
      #v(4pt)
      #text(font: font-sans, size: 4.8pt, weight: "bold", fill: c-soft, tracking: 0.12em, "01 · INCIDENT HEADLINE")
      #v(1pt)
      #set par(leading: 0.24em)
      #text(font: font-headline, size: 17.8pt, weight: "bold", fill: c-ink, tracking: -0.015em, inc.title)
    ]#label(inc.id)

    #v(4pt)

    // ── DATELINE / WIRE METADATA STRIP (Fields 02, 03, 04, 07, 09) ─────────
    #double-rule(top-w: 0.9pt, bot-w: 0.4pt, gap-h: 1.4pt)
    #block(width: 100%, inset: (y: 4pt), breakable: false)[
      #grid(
        columns: (1.05fr, 0.4pt, 1.1fr, 0.4pt, 1.15fr, 0.4pt, 1.25fr),
        gutter: 5pt,
        [ #text(font: font-mono, size: 4.9pt, weight: "bold", fill: c-navy, "02 · OCCURRED") #linebreak() #text(font: font-sans, size: 6.1pt, weight: "semibold", fill: c-ink, inc.occ_date) ],
        line(angle: 90deg, length: 7.5mm, stroke: 0.4pt + c-rule),
        [ #text(font: font-mono, size: 4.9pt, weight: "bold", fill: c-ochre, "03 · DISCLOSED") #linebreak() #text(font: font-sans, size: 6.1pt, weight: "semibold", fill: c-ink, inc.disc_date) ],
        line(angle: 90deg, length: 7.5mm, stroke: 0.4pt + c-rule),
        [ #text(font: font-mono, size: 4.9pt, weight: "bold", fill: c-charcoal, "04 · DATELINE / LOCATION") #linebreak() #text(font: font-sans, size: 6.1pt, weight: "semibold", fill: c-ink, inc.location) ],
        line(angle: 90deg, length: 7.5mm, stroke: 0.4pt + c-rule),
        [ #text(font: font-mono, size: 4.9pt, weight: "bold", fill: sc.fg, "05 · SUBCATEGORY") #linebreak() #text(font: font-sans, size: 6.1pt, weight: "semibold", fill: c-ink, inc.subcategory) ],
      )
    ]
    #line(length: 100%, stroke: 0.5pt + c-rule)
    #block(width: 100%, inset: (y: 3.5pt), breakable: false)[
      #grid(
        columns: (1.28fr, 0.4pt, 1fr),
        gutter: 6pt,
        [ #text(font: font-mono, size: 4.9pt, weight: "bold", fill: c-charcoal, "07 · PARTIES, AGENCIES & INDIVIDUALS: ") #text(font: font-sans, size: 6.15pt, fill: c-ink, inc.actors) ],
        line(angle: 90deg, length: 6.5mm, stroke: 0.4pt + c-rule),
        [ #text(font: font-mono, size: 4.9pt, weight: "bold", fill: c-charcoal, "09 · AI SYSTEM: ") #text(font: font-sans, size: 6.15pt, fill: c-ink, inc.ai_system) ],
      )
    ]
    #line(length: 100%, stroke: 0.8pt + c-ink)
    #v(6pt)

    // ── TRUE ASYMMETRIC 3-COLUMN BROADSHEET BODY (2-Col Well + 1-Col Factfile Rail)
    #grid(
      columns: (2.05fr, 0.5pt, 1fr),
      gutter: 8pt,
      // ══ LEFT 2-COLUMN EDITORIAL WELL ════════════════════════════════════
      [
        // Field 08 — Lead Feature with Giant Broadsheet Drop Cap!
        #text(font: font-sans, size: 5.3pt, weight: "bold", fill: c-crimson, tracking: 0.1em, "08 · DETAILED INCIDENT REPORT")
        #v(2.5pt)
        #dropcap-para(inc.description, cap-col: sc.fg, sz: 8.0pt, leading-val: 0.46em)

        #v(8pt)

        // Fields 10 & 11 — Classic Hairline-Divided News Sub-Columns
        #grid(
          columns: (1fr, 0.45pt, 1fr),
          gutter: 7pt,
          news-sub("10", "Root Cause & Factors", inc.root_cause, accent: c-ochre, sz: 7.45pt, leading-val: 0.44em),
          line(angle: 90deg, length: 24mm, stroke: 0.45pt + c-rule),
          news-sub("11", "How It Occurred (Vector)", inc.how_occurred, accent: c-navy, sz: 7.45pt, leading-val: 0.44em),
        )

        #v(8pt)

        // Fields 12 & 13 — FT Salmon / Tinted Editorial Factbox
        #block(
          width: 100%,
          fill: sc.bg,
          stroke: (top: 1.8pt + sc.fg, bottom: 0.7pt + sc.bd),
          inset: (x: 8pt, y: 6pt),
          breakable: false,
        )[
          #text(font: font-sans, size: 5.2pt, weight: "bold", fill: sc.fg, tracking: 0.12em, "THE FALLOUT  ·  IMPACT & CONSEQUENCES")
          #v(3.5pt)
          #grid(
            columns: (1fr, 0.45pt, 1fr),
            gutter: 7pt,
            [
              #text(font: font-mono, size: 5.2pt, weight: "bold", fill: sc.fg, "12 · IMPACT")
              #v(1.8pt)
              #set par(leading: 0.44em, justify: true)
              #text(font: font-body, size: 7.35pt, fill: c-ink, inc.impact)
            ],
            line(angle: 90deg, length: 22mm, stroke: 0.45pt + sc.bd),
            [
              #text(font: font-mono, size: 5.2pt, weight: "bold", fill: c-charcoal, "13 · CONSEQUENCES")
              #v(1.8pt)
              #set par(leading: 0.44em, justify: true)
              #text(font: font-body, size: 7.35pt, fill: c-ink, inc.consequences)
            ],
          )
        ]

        #v(8pt)

        // Fields 14 & 15 — Response & Regulatory Sub-Columns
        #grid(
          columns: (1fr, 0.45pt, 1fr),
          gutter: 7pt,
          news-sub("14", "Response & Mitigation", inc.response, accent: c-teal, sz: 7.4pt, leading-val: 0.44em),
          line(angle: 90deg, length: 22mm, stroke: 0.45pt + c-rule),
          news-sub("15", "Regulatory & Legal", inc.regulatory, accent: c-plum, sz: 7.4pt, leading-val: 0.44em),
        )
      ],

      // Vertical Broadsheet Column Rule
      line(angle: 90deg, length: 170mm, stroke: 0.5pt + c-rule),

      // ══ RIGHT FACTFILE / DISPATCH RAIL (34% Width Parchment Column) ═════
      block(
        width: 100%,
        fill: c-parchment,
        stroke: (top: 2pt + c-ink, bottom: 0.7pt + c-ink),
        inset: (x: 7pt, y: 6pt),
        breakable: false,
      )[
        #align(center, text(font: font-sans, size: 5.3pt, weight: "bold", fill: c-ink, tracking: 0.14em, "CASE FACTFILE & VISUAL"))
        #v(3.5pt)

        // Native Vector Category Ink Vignette!
        #category-vignette(inc.category, sc.fg)

        #v(6pt)
        // Field 06 — Print Severity Stamp + 4-Pip Gauge
        #block(width: 100%, fill: c-white, stroke: 0.45pt + c-rule, inset: (x: 6pt, y: 4.5pt))[
          #grid(
            columns: (1fr, auto),
            align: horizon,
            [
              #text(font: font-mono, size: 4.8pt, weight: "bold", fill: c-muted, "06 · SEVERITY RATING")
              #linebreak()
              #text(font: font-display, size: 15pt, fill: sc.fg, tracking: 0.04em, upper(inc.severity))
            ],
            sev-pips(inc.severity, w: 6.5pt, ht: 3.4pt)
          )
        ]

        #v(6pt)
        // Mini Chronology Wire (Aligned 2-Row Timeline)
        #text(font: font-mono, size: 5.0pt, weight: "bold", fill: c-charcoal, tracking: 0.08em, "CHRONOLOGY WIRE")
        #v(3.5pt)
        #grid(
          columns: (8pt, 1fr),
          column-gutter: 4pt,
          row-gutter: 5pt,
          align: (center + top, left + top),
          box(inset: (top: 1.5pt), box(width: 4.8pt, height: 4.8pt, radius: 10pt, fill: c-navy)),
          [
            #text(font: font-mono, size: 4.6pt, fill: c-navy, weight: "bold", "OCCURRED")
            #linebreak()
            #text(font: font-sans, size: 5.55pt, fill: c-ink, inc.occ_date)
          ],
          box(inset: (top: 1.5pt), box(width: 4.8pt, height: 4.8pt, radius: 10pt, fill: c-ochre)),
          [
            #text(font: font-mono, size: 4.6pt, fill: c-ochre, weight: "bold", "PUBLICLY DISCLOSED")
            #linebreak()
            #text(font: font-sans, size: 5.55pt, fill: c-ink, inc.disc_date)
          ],
        )

        #v(6pt)
        #line(length: 100%, stroke: 0.5pt + c-rule)
        #v(5pt)

        // Field 16 — Current Status Wire Box
        #text(font: font-mono, size: 5.1pt, weight: "bold", fill: c-ink, tracking: 0.08em, "16 · CURRENT STATUS")
        #v(2pt)
        #set par(leading: 0.42em, justify: false)
        #text(font: font-body, size: 7.05pt, fill: c-charcoal, inc.status)

        #v(6pt)
        // Field 17 — Editor's Takeaways Pull-Quote Callout!
        #block(
          width: 100%,
          fill: c-forest-bg,
          stroke: (top: 1.6pt + c-forest, bottom: 0.5pt + c-forest-bd),
          inset: (x: 6pt, y: 5pt),
        )[
          #text(font: font-mono, size: 5.0pt, weight: "bold", fill: c-forest, tracking: 0.08em, "17 · EDITOR'S TAKEAWAYS")
          #v(2.5pt)
          #set par(leading: 0.45em, justify: false)
          #text(font: font-headline, size: 7.6pt, style: "italic", fill: c-ink, inc.lessons)
        ]

        #v(5pt)
        // Evidence Verification Micro-Badge
        #text(font: font-mono, size: 4.7pt, fill: c-soft, "ARCHIVE REF · " + inc.id + " · " + upper(inc.region))
      ]
    )

    #v(1fr)

    // ── FULL-WIDTH BROADSHEET BIBLIOGRAPHY — FIELD 18 ─────────────────────
    #double-rule(top-w: 1.3pt, bot-w: 0.4pt, gap-h: 1.5pt)
    #v(3.5pt)
    #text(font: font-sans, size: 5.3pt, weight: "bold", fill: c-ink, tracking: 0.1em, "18 · SOURCES, OFFICIAL FILINGS & VERIFICATION RECORD")
    #v(2.5pt)
    #grid(
      columns: (1fr,) * calc.min(inc.sources.len(), 3),
      gutter: 10pt,
      ..inc.sources.enumerate().map(((si, src)) => [
        #text(font: font-mono, size: 5.6pt, weight: "bold", fill: c-crimson)[#str(si + 1).]
        #text(font: font-sans, size: 6.0pt, weight: "bold", fill: c-ink)[#src.pub]
        #text(font: font-headline, size: 5.95pt, style: "italic", fill: c-charcoal)[ — #src.title]
        #linebreak()
        #link(src.url)[#text(font: font-mono, size: 5.2pt, fill: c-navy, underline(src.url))]
      ])
    )
    #v(2.5pt)
    #text(font: font-sans, size: 5.1pt, style: "italic", fill: c-muted)[
      Verification note: #inc.evidence_note Missing or unreleased attributes are marked "Not publicly disclosed."
    ]
  ]
}
