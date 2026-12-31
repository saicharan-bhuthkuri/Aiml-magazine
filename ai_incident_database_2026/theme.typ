// The AI Incident Chronicle — Collector's Broadsheet Edition Design System v4.0
// Pulitzer / SND Gold Medal craft: halftone engraving plates, diamond print flourishes,
// balanced multi-column news wells, crisp data halos & zero dangling column rules.
// Exclusively static installed Windows fonts (zero Typst 0.14.2 warnings).

#let font-headline = "Libertinus Serif"
#let font-display  = "Bebas Neue"
#let font-body     = "Caladea"
#let font-sans     = "Segoe UI"
#let font-mono     = "Consolas"

// ── Archival Newsprint & Press Spot-Color Palette ───────────────────────────
#let c-paper       = rgb("#FAF6EE")   // Rich warm archival newsprint
#let c-parchment   = rgb("#EFE8D8")   // Warm Factfile / sidebar stock
#let c-salmon      = rgb("#F5E6DC")   // Classic Financial Times feature wash
#let c-white       = rgb("#FFFFFF")

#let c-ink         = rgb("#12100E")   // Deep letterpress carbon ink
#let c-charcoal    = rgb("#2D2823")   // Secondary editorial ink
#let c-muted       = rgb("#625A50")   // Folio / caption ink
#let c-soft        = rgb("#918779")   // Fine metadata ink
#let c-rule        = rgb("#CBC1B0")   // Crisp column hairline
#let c-rule-lt     = rgb("#DED6C7")   // Soft table hairline
#let c-gold        = rgb("#9E7722")   // Antique press brass accent

// Classic Broadsheet Spot Inks
#let c-crimson     = rgb("#941919")   // Deep Press Crimson (Critical)
#let c-crimson-bg  = rgb("#F7E8E5")
#let c-crimson-bd  = rgb("#DAB4AE")

#let c-ochre       = rgb("#9F5910")   // Burnt FT Ochre (High)
#let c-ochre-bg    = rgb("#F7EDE0")
#let c-ochre-bd    = rgb("#DEC09A")

#let c-navy        = rgb("#143B64")   // Broadsheet Ink Blue (Medium / Links)
#let c-navy-bg     = rgb("#E6EEF5")
#let c-navy-bd     = rgb("#B1C5DA")

#let c-forest      = rgb("#1B5536")   // Botanical Print Green (Low / Lessons)
#let c-forest-bg   = rgb("#E6F0EA")
#let c-forest-bd   = rgb("#B1CDBA")

#let c-plum        = rgb("#582270")
#let c-teal        = rgb("#125753")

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
    (fg: c-teal, bg: rgb("#E4F1F0"), bd: rgb("#AED2CF"))
  } else if ev.starts-with("Ongoing") {
    (fg: c-plum, bg: rgb("#EFE7F4"), bd: rgb("#C9B2DA"))
  } else if ev.starts-with("Allegation") or ev.starts-with("Preliminary") {
    (fg: rgb("#933210"), bg: rgb("#F6E8E0"), bd: rgb("#DDBAA6"))
  } else {
    (fg: c-navy, bg: c-navy-bg, bd: c-navy-bd)
  }
}

// ── Classic Letterpress Ornaments & Rules ───────────────────────────────────
#let double-rule(top-w: 1.6pt, bot-w: 0.45pt, gap-h: 1.7pt, col: c-ink) = {
  block(width: 100%, above: 0pt, below: 0pt)[
    #line(length: 100%, stroke: top-w + col)
    #v(gap-h)
    #line(length: 100%, stroke: bot-w + col)
  ]
}

#let diamond-rule(col: c-rule, gem-col: c-crimson, w: 100%) = {
  block(width: w, above: 0pt, below: 0pt)[
    #grid(
      columns: (1fr, auto, 1fr),
      gutter: 5pt,
      align: horizon,
      line(length: 100%, stroke: 0.45pt + col),
      text(font: font-sans, size: 5.5pt, fill: gem-col, "◆"),
      line(length: 100%, stroke: 0.45pt + col),
    )
  ]
}

#let stamp(txt, fg, bg, bd, sz: 5.1pt) = {
  box(
    fill: bg,
    stroke: 0.55pt + bd,
    inset: (x: 4.2pt, y: 1.6pt),
    text(font: font-sans, size: sz, weight: "bold", fill: fg, tracking: 0.08em, txt)
  )
}

#let sev-dot(sev, sz: 4.6pt) = {
  let sc = sev-colors(sev)
  box(width: sz, height: sz, radius: 10pt, fill: sc.fg)
}

#let sev-pips(sev, w: 8.5pt, ht: 3.3pt) = {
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

// Corner Registration Bracket Ornament (for Cover, Plates & Imprint)
#let plate-corners(col: c-ink, len: 5pt, thick: 0.7pt) = {
  place(top + left, dx: -1pt, dy: -1pt, box[
    #place(top + left, line(start: (0pt, 0pt), end: (len, 0pt), stroke: thick + col))
    #place(top + left, line(start: (0pt, 0pt), end: (0pt, len), stroke: thick + col))
  ])
  place(top + right, dx: 1pt, dy: -1pt, box[
    #place(top + right, line(start: (-len, 0pt), end: (0pt, 0pt), stroke: thick + col))
    #place(top + right, line(start: (0pt, 0pt), end: (0pt, len), stroke: thick + col))
  ])
  place(bottom + left, dx: -1pt, dy: 1pt, box[
    #place(bottom + left, line(start: (0pt, 0pt), end: (len, 0pt), stroke: thick + col))
    #place(bottom + left, line(start: (0pt, -len), end: (0pt, 0pt), stroke: thick + col))
  ])
  place(bottom + right, dx: 1pt, dy: 1pt, box[
    #place(bottom + right, line(start: (-len, 0pt), end: (0pt, 0pt), stroke: thick + col))
    #place(bottom + right, line(start: (0pt, -len), end: (0pt, 0pt), stroke: thick + col))
  ])
}

// Classic Broadsheet Press-Ink Initial Block
#let dropcap-para(body-txt, cap-col: c-crimson, sz: 8.3pt, leading-val: 0.49em, cap-sz: 9.6mm) = {
  let first = body-txt.slice(0, 1)
  let rest  = body-txt.slice(1)
  grid(
    columns: (auto, 1fr),
    gutter: 5.5pt,
    align: top,
    box(
      width: cap-sz, height: cap-sz,
      fill: cap-col,
      stroke: 0.6pt + c-ink,
      inset: 0pt,
      [
        #place(center + horizon, rect(width: cap-sz - 1.5mm, height: cap-sz - 1.5mm, stroke: 0.35pt + c-white.transparentize(55%)))
        #align(center + horizon, text(font: font-headline, size: 21pt, weight: "bold", fill: c-white, first))
      ]
    ),
    [
      #set par(leading: leading-val, justify: true)
      #text(font: font-body, size: sz, fill: c-ink, rest)
    ]
  )
}

// Broadsheet Section Masthead Banner with Diamond Flourish
#let section-banner(num, deck-kicker, title-txt, subtitle-txt: none) = {
  block(width: 100%, below: 7pt, breakable: false)[
    #double-rule(top-w: 1.9pt, bot-w: 0.45pt, gap-h: 1.8pt)
    #v(3pt)
    #grid(
      columns: (auto, 1fr, auto),
      align: horizon,
      text(font: font-sans, size: 5.6pt, weight: "bold", fill: c-crimson, tracking: 0.14em, "SECTION " + num),
      align(center, text(font: font-sans, size: 5.5pt, weight: "bold", fill: c-gold, tracking: 0.16em, "◆  " + upper(deck-kicker) + "  ◆")),
      text(font: font-mono, size: 5.4pt, fill: c-soft, "2026 ANNUAL EDITION")
    )
    #v(3pt)
    #text(font: font-headline, size: 24pt, weight: "bold", fill: c-ink, tracking: -0.015em, title-txt)
    #if subtitle-txt != none {
      v(1.5pt)
      set par(leading: 0.44em)
      text(font: font-headline, size: 9.2pt, style: "italic", fill: c-charcoal, subtitle-txt)
    }
    #v(4pt)
    #line(length: 100%, stroke: 0.65pt + c-ink)
  ]
}

// ── Subtle Halftone Dot Texture Helper (Pure Vector Print Engraving Feel!) ──
#let halftone-band(ink, rows: 3, cols: 16, dx0: -18mm, dy0: -10mm, sx: 2.4mm, sy: 2.2mm, r: 0.65pt) = {
  for ry in range(0, rows) {
    for rx in range(0, cols) {
      let off = if calc.rem(ry, 2) == 1 { sx / 2 } else { 0mm }
      place(center + horizon, dx: dx0 + rx * sx + off, dy: dy0 + ry * sy,
        circle(radius: r, fill: ink.transparentize(84%))
      )
    }
  }
}

// ── 11 Archival Editorial Engraving Plates (26mm Duotone Vector Art!) ───────
#let category-vignette(cat, col, fig-code) = {
  let ink = col
  let tag = upper(cat.split(" ").at(0).replace(",", ""))
  block(
    width: 100%, height: 27mm,
    fill: c-white,
    stroke: (top: 1.4pt + ink, bottom: 0.7pt + c-ink, left: 0.45pt + c-rule, right: 0.45pt + c-rule),
    inset: 5pt,
    breakable: false,
  )[
    // Registration frame + subtle halftone engraving dots
    #place(center + horizon, rect(width: 96%, height: 90%, stroke: 0.25pt + c-rule-lt))
    #halftone-band(ink, rows: 5, cols: 17, dx0: -19.5mm, dy0: -7.5mm, sx: 2.4mm, sy: 3.4mm, r: 0.55pt)
    #plate-corners(col: c-ink, len: 3.5pt, thick: 0.6pt)

    #if cat.starts-with("Cyber") {
      // Engraved Network Shield + Key Matrix + Perimeter Radar
      place(center + horizon, circle(radius: 10.5mm, stroke: (paint: ink.transparentize(55%), thickness: 0.45pt, dash: "dashed")))
      place(center + horizon, dx: -15mm, circle(radius: 7pt, stroke: 0.8pt + ink, fill: ink.transparentize(86%)))
      place(center + horizon, dx: -15mm, circle(radius: 2.2pt, fill: ink))
      place(center + horizon, dx: 0mm, rect(width: 12mm, height: 13mm, stroke: 1.25pt + c-ink, radius: (bottom: 5.5mm), fill: ink.transparentize(85%)))
      place(center + horizon, dx: 0mm, rect(width: 9mm, height: 9.5mm, stroke: 0.5pt + ink, radius: (bottom: 4mm), fill: c-white.transparentize(25%)))
      place(center + horizon, dx: 0mm, line(start: (-3mm, 0mm), end: (3mm, 0mm), stroke: 1pt + ink))
      place(center + horizon, dx: 0mm, line(start: (0mm, -3mm), end: (0mm, 3mm), stroke: 1pt + ink))
      place(center + horizon, dx: 15mm, circle(radius: 7pt, stroke: 0.8pt + ink, fill: ink.transparentize(86%)))
      place(center + horizon, dx: 15mm, circle(radius: 2.2pt, fill: ink))
      place(center + horizon, dx: -8.5mm, line(start: (-4mm, 0mm), end: (2.5mm, 0mm), stroke: (paint: ink, thickness: 0.75pt, dash: "dashed")))
      place(center + horizon, dx: 8.5mm, line(start: (-2.5mm, 0mm), end: (4mm, 0mm), stroke: (paint: ink, thickness: 0.75pt, dash: "dashed")))
    } else if cat.starts-with("Autonomous") {
      // Engraved Swarm Breakout — Breached Sandbox + Radiating Escape Vectors
      place(center + horizon, dx: -4mm, rect(width: 21mm, height: 13.5mm, stroke: (paint: c-ink, thickness: 0.9pt, dash: "dashed"), fill: ink.transparentize(90%)))
      place(center + horizon, dx: -4mm, rect(width: 17mm, height: 9.5mm, stroke: 0.35pt + c-rule, fill: none))
      place(center + horizon, dx: -8mm, dy: -2mm, circle(radius: 2.5pt, fill: c-ink))
      place(center + horizon, dx: -3mm, dy: 2.5mm, circle(radius: 2.2pt, fill: c-ink))
      place(center + horizon, dx: -6mm, dy: 4mm, circle(radius: 1.7pt, fill: c-charcoal))
      place(center + horizon, dx: 1mm, dy: -2.5mm, circle(radius: 1.9pt, fill: ink))
      // Breach arc & escaped red nodes
      place(center + horizon, dx: 12mm, dy: -4mm, circle(radius: 5.5pt, fill: ink.transparentize(78%)))
      place(center + horizon, dx: 12mm, dy: -4mm, circle(radius: 2.8pt, fill: ink))
      place(center + horizon, dx: 16.5mm, dy: 3mm, circle(radius: 2.3pt, fill: c-crimson))
      place(center + horizon, dx: 10mm, dy: 5.5mm, circle(radius: 1.8pt, fill: ink))
      place(center + horizon, line(start: (-3mm, 2.5mm), end: (11.5mm, -3.8mm), stroke: 0.9pt + ink))
      place(center + horizon, line(start: (1mm, -2.5mm), end: (16mm, 2.8mm), stroke: (paint: c-crimson, thickness: 0.65pt, dash: "dotted")))
    } else if cat.starts-with("Misinformation") {
      // Engraved Broadcast Spectrum & Split Mirror Frame
      place(center + horizon, rect(width: 39mm, height: 15mm, stroke: 0.45pt + c-rule, fill: none))
      for i in range(-8, 9) {
        let hh = if calc.rem(calc.abs(i), 3) == 0 { 12mm } else if calc.rem(calc.abs(i), 2) == 0 { 7.8mm } else { 4.2mm }
        let bar-col = if calc.abs(i) <= 2 { ink } else if calc.abs(i) <= 5 { ink.transparentize(35%) } else { c-charcoal.transparentize(55%) }
        place(center + horizon, dx: i * 2.15mm, rect(width: 1.15mm, height: hh, fill: bar-col))
      }
      place(center + horizon, line(start: (-20mm, 0mm), end: (20mm, 0mm), stroke: 0.6pt + c-ink))
    } else if cat.starts-with("Legal") {
      // Classical Engraved Courthouse Pediment, Columns & Steps
      place(center + horizon, dy: -6mm, polygon(fill: ink.transparentize(82%), stroke: 1.05pt + c-ink, (-16mm, 2.5mm), (0mm, -4mm), (16mm, 2.5mm)))
      place(center + horizon, dy: -3.2mm, rect(width: 31mm, height: 1.1mm, fill: ink))
      for cx in (-11mm, -5.5mm, 0mm, 5.5mm, 11mm) {
        place(center + horizon, dx: cx, dy: 1.2mm, rect(width: 2.0mm, height: 8.2mm, fill: c-ink))
        place(center + horizon, dx: cx, dy: -2.4mm, rect(width: 3.1mm, height: 0.8mm, fill: ink))
      }
      place(center + horizon, dy: 6.2mm, rect(width: 31mm, height: 1.1mm, fill: ink))
      place(center + horizon, dy: 7.8mm, rect(width: 34mm, height: 1.4mm, fill: c-ink))
    } else if cat.starts-with("Privacy") {
      // Engraved Vault Aperture + Compass Ticks
      place(center + horizon, circle(radius: 9.2mm, stroke: 0.5pt + c-rule))
      place(center + horizon, circle(radius: 7.4mm, stroke: 1.35pt + c-ink, fill: ink.transparentize(88%)))
      place(center + horizon, circle(radius: 5.0mm, stroke: (paint: ink, thickness: 0.75pt, dash: "dashed")))
      place(center + horizon, dy: -1.1mm, circle(radius: 2.0mm, fill: ink))
      place(center + horizon, dy: 2.4mm, rect(width: 1.8mm, height: 4.0mm, fill: ink))
      for ax in (-13.5mm, 13.5mm) {
        place(center + horizon, dx: ax, line(start: (-4mm, 0mm), end: (4mm, 0mm), stroke: 0.65pt + ink))
        place(center + horizon, dx: ax, line(start: (-2mm, -2.5mm), end: (2mm, -2.5mm), stroke: 0.4pt + c-rule))
        place(center + horizon, dx: ax, line(start: (-2mm, 2.5mm), end: (2mm, 2.5mm), stroke: 0.4pt + c-rule))
      }
    } else if cat.starts-with("Safety") {
      // Engraved Autonomous Highway Trajectory + Hazard Warning Beacon
      place(center + horizon, rect(width: 40mm, height: 12mm, fill: c-parchment.transparentize(40%), stroke: none))
      place(center + horizon, line(start: (-20mm, -6mm), end: (20mm, -6mm), stroke: 1.0pt + c-ink))
      place(center + horizon, line(start: (-20mm, 6mm), end: (20mm, 6mm), stroke: 1.0pt + c-ink))
      place(center + horizon, line(start: (-20mm, 0mm), end: (20mm, 0mm), stroke: (paint: c-muted, thickness: 0.75pt, dash: "dashed")))
      place(center + horizon, dx: -10mm, rect(width: 11mm, height: 5.2mm, radius: 1.2pt, fill: c-ink))
      place(center + horizon, dx: -10mm, rect(width: 5.5mm, height: 3.4mm, radius: 0.6pt, fill: ink.transparentize(40%)))
      place(center + horizon, dx: -1mm, line(start: (-3.5mm, 0mm), end: (4.5mm, 0mm), stroke: (paint: c-crimson, thickness: 0.8pt, dash: "dotted")))
      place(center + horizon, dx: 10mm, polygon(fill: c-crimson.transparentize(78%), stroke: 1.15pt + c-crimson, (-4.5mm, 4.2mm), (0mm, -4.5mm), (4.5mm, 4.2mm)))
      place(center + horizon, dx: 10mm, dy: 0.9mm, text(font: font-headline, size: 7.5pt, weight: "bold", fill: c-crimson, "!"))
    } else if cat.starts-with("Healthcare") {
      // Engraved Clinical Chart Grid + ECG Trace Failing Flat
      for gy in (-5mm, 0mm, 5mm) {
        place(center + horizon, dy: gy, line(start: (-20mm, 0mm), end: (20mm, 0mm), stroke: 0.3pt + c-rule))
      }
      for gx in (-15mm, -10mm, -5mm, 0mm, 5mm, 10mm, 15mm) {
        place(center + horizon, dx: gx, line(start: (0mm, -7mm), end: (0mm, 7mm), stroke: 0.3pt + c-rule))
      }
      place(center + horizon, polygon(stroke: 1.25pt + ink, fill: none,
        (-19mm, 0mm), (-12mm, 0mm), (-9.5mm, -6.5mm), (-7mm, 6.5mm), (-4.5mm, -2.5mm), (-2mm, 0mm), (5mm, 0mm), (7.5mm, 3.2mm), (9.5mm, 1.5mm), (19mm, 1.5mm)
      ))
      place(center + horizon, dx: 9.5mm, dy: 1.5mm, circle(radius: 4.5pt, fill: c-crimson.transparentize(75%)))
      place(center + horizon, dx: 9.5mm, dy: 1.5mm, circle(radius: 2.2pt, fill: c-crimson))
    } else if cat.starts-with("Hallucination") {
      // Engraved Folio Sheet + Magnifying Glass Exposing Phantom Citation
      place(center + horizon, dx: -5mm, rect(width: 19mm, height: 15mm, fill: c-parchment.transparentize(40%), stroke: 0.75pt + c-ink))
      for ly in (-4.8mm, -2.0mm, 0.8mm, 3.6mm) {
        place(center + horizon, dx: -5mm, dy: ly, line(start: (-7mm, 0mm), end: (7mm, 0mm), stroke: 0.75pt + c-charcoal))
      }
      place(center + horizon, dx: 6.5mm, dy: -0.5mm, circle(radius: 6.0mm, stroke: 1.3pt + ink, fill: c-white))
      place(center + horizon, dx: 6.5mm, dy: -0.5mm, text(font: font-headline, size: 10pt, weight: "bold", fill: c-crimson, "?"))
      place(center + horizon, dx: 12mm, dy: 5.2mm, line(start: (-1.8mm, -1.8mm), end: (3.2mm, 3.2mm), stroke: 1.7pt + c-ink))
    } else if cat.starts-with("Bias") {
      // Engraved Balance Scale Tipped Out of Equilibrium
      place(center + horizon, dy: 6.2mm, rect(width: 18mm, height: 1.6mm, fill: c-ink))
      place(center + horizon, dy: 0mm, rect(width: 1.3mm, height: 12mm, fill: c-ink))
      place(center + horizon, dy: -5.5mm, circle(radius: 2pt, fill: ink))
      place(center + horizon, dy: -2.8mm, line(start: (-14mm, -2.5mm), end: (14mm, 2.8mm), stroke: 1.35pt + c-ink))
      place(center + horizon, dx: -14mm, dy: -2.5mm, rect(width: 7.5mm, height: 2.2mm, fill: ink))
      place(center + horizon, dx: 14mm, dy: 2.8mm, rect(width: 7.5mm, height: 2.2mm, fill: c-crimson))
      place(center + horizon, dx: -14mm, dy: -0.5mm, line(start: (-2.5mm, -2mm), end: (2.5mm, -2mm), stroke: 0.5pt + c-charcoal))
    } else if cat.starts-with("Corporate") {
      // Engraved Institutional Monolith & Oversight Grid
      place(center + horizon, dy: -5.8mm, rect(width: 28mm, height: 2.4mm, fill: c-ink))
      for bx in (-10.5mm, -3.5mm, 3.5mm, 10.5mm) {
        place(center + horizon, dx: bx, dy: 0.5mm, rect(width: 4.5mm, height: 8.5mm, fill: ink.transparentize(72%), stroke: 0.75pt + c-ink))
        place(center + horizon, dx: bx, dy: 0.5mm, line(start: (0mm, -3.5mm), end: (0mm, 3.5mm), stroke: 0.35pt + ink))
      }
      place(center + horizon, dy: 6.2mm, rect(width: 32mm, height: 1.6mm, fill: c-ink))
    } else {
      // Engraved Copyright / IP Archival Press Seal
      place(center + horizon, circle(radius: 9.2mm, stroke: (paint: ink, thickness: 0.6pt, dash: "dashed")))
      place(center + horizon, circle(radius: 7.2mm, stroke: 1.4pt + c-ink, fill: ink.transparentize(88%)))
      place(center + horizon, text(font: font-headline, size: 13pt, weight: "bold", fill: ink, "©"))
      for ax in (-14.5mm, 14.5mm) {
        place(center + horizon, dx: ax, line(start: (-4mm, 0mm), end: (4mm, 0mm), stroke: 0.65pt + c-rule))
      }
    }

    // Bottom Plate Caption Line (pulled clear of corner registration brackets)
    #place(bottom + left, dx: 4pt, dy: -1.2pt, text(font: font-mono, size: 4.15pt, weight: "bold", fill: c-charcoal, tracking: 0.08em, "PLATE IV-" + fig-code))
    #place(bottom + right, dx: -4pt, dy: -1.2pt, text(font: font-mono, size: 4.1pt, fill: c-soft, tracking: 0.09em, tag))
  ]
}

// ── Broadsheet Data Charts (FT / WSJ / Economist Aesthetic + Crisp Halos!) ──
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

// Upgraded 12-Month FT/WSJ Column Chart with Y-Axis Ticks + Crisp White Label Halos!
#let vbar-chart(items, max-val: none, chart-h: 32mm, mean-val: none) = {
  let mx = if max-val == none { calc.max(..items.map(it => it.val), 1) } else { max-val }
  block(
    width: 100%,
    fill: c-white,
    stroke: (top: 1.6pt + c-ink, bottom: 0.8pt + c-ink),
    inset: (x: 10pt, y: 7pt),
  )[
    #box(width: 100%, height: chart-h + 18mm)[
      // Y-Axis Gridlines & Numeric Ticks (0, 2, 4, 6, 8)
      #for tick in (0, 2, 4, 6, 8) {
        let frac = tick / mx
        let gy = chart-h * (1 - frac) + 7.5mm
        place(top + left, dx: 6mm, dy: gy, line(length: 100% - 6mm, stroke: if tick == 0 { 0.7pt + c-ink } else { 0.35pt + c-rule-lt }))
        place(top + left, dx: 0mm, dy: gy - 1.7mm, text(font: font-mono, size: 5.0pt, fill: c-muted, str(tick)))
      }
      // Mean Reference Line (behind white-halo bar values!)
      #if mean-val != none {
        let my = chart-h * (1 - mean-val / mx) + 7.5mm
        place(top + left, dx: 6mm, dy: my, line(length: 100% - 6mm, stroke: (paint: c-crimson, thickness: 0.85pt, dash: "dashed")))
        place(top + left, dx: 7mm, dy: my - 3.9mm, box(fill: c-white, inset: (x: 2pt, y: 0.4pt))[
          #text(font: font-mono, size: 4.9pt, weight: "bold", fill: c-crimson, "MEAN " + str(mean-val) + " / MO")
        ])
      }
      // Columns with solid opaque white-halo numeric labels cleanly masking reference lines
      #place(bottom + left, dx: 6mm, dy: -1.5mm, block(width: 100% - 6mm)[
        #grid(
          columns: (1fr,) * items.len(),
          gutter: 5pt,
          align: bottom + center,
          ..items.map(it => {
            let bh = calc.max(2.5mm, (it.val / mx) * chart-h)
            let col = if "color" in it { it.color } else { c-navy }
            block(width: 100%)[
              #align(center)[
                #box(fill: c-white, outset: (x: 1.5pt, y: 0.8pt), inset: (x: 1.5pt, y: 0.5pt))[
                  #text(font: font-mono, size: 6.4pt, weight: "bold", fill: c-ink, str(it.val))
                ]
                #v(1.6pt)
                #box(width: 68%, height: bh, fill: col)
                #v(2.0pt)
                #line(length: 100%, stroke: 0.7pt + c-ink)
                #v(2pt)
                #text(font: font-sans, size: 5.7pt, weight: "bold", fill: c-charcoal, tracking: 0.05em, it.label)
              ]
            ]
          })
        )
      ])
    ]
  ]
}

// Mini Front-Page 12-Month Sparkline Chart
#let mini-sparkline(counts, bar-h: 11mm) = {
  let mx = calc.max(..counts, 1)
  block(width: 100%, fill: c-white, stroke: (top: 0.9pt + c-ink, bottom: 0.6pt + c-ink), inset: (x: 4pt, y: 3.5pt))[
    #grid(
      columns: (1fr,) * counts.len(),
      gutter: 1.5pt,
      align: bottom + center,
      ..counts.enumerate().map(((i, v)) => {
        let bh = calc.max(1.2mm, (v / mx) * bar-h)
        let col = if v >= 7 { c-crimson } else if v >= 5 { c-ochre } else if v >= 4 { c-navy } else { c-charcoal }
        box(width: 100%, height: bh, fill: col)
      })
    )
    #v(1.5pt)
    #grid(
      columns: (1fr, 1fr, 1fr),
      text(font: font-mono, size: 4.1pt, fill: c-muted, "JAN"),
      align(center, text(font: font-mono, size: 4.1pt, fill: c-muted, "JUN")),
      align(right, text(font: font-mono, size: 4.1pt, weight: "bold", fill: c-crimson, "DEC (8)")),
    )
  ]
}

// ── Broadsheet Sub-Column Editorial Block ───────────────────────────────────
#let news-sub(num, lbl, body-txt, accent: c-ink, sz: 7.75pt, leading-val: 0.47em) = {
  block(width: 100%, breakable: false)[
    #line(length: 100%, stroke: 1.25pt + accent)
    #v(2.8pt)
    #text(font: font-sans, size: 5.4pt, weight: "bold", fill: accent, tracking: 0.09em)[#num · #upper(lbl)]
    #v(2.5pt)
    #set par(leading: leading-val, justify: true)
    #text(font: font-body, size: sz, fill: c-ink, body-txt)
  ]
}

// ── COLLECTOR'S 1-PAGE BROADSHEET INCIDENT DOSSIER (ALL 18 FIELDS) ──────────
#let incident-page(inc, idx-num, total-num) = {
  let sc = sev-colors(inc.severity)
  let ec = status-colors(inc.evidence)
  let code-short = inc.id.replace("INC-2026-", "")

  page(
    paper: "a4",
    margin: (top: 10.5mm, bottom: 10mm, left: 12.8mm, right: 11mm),
    fill: c-paper,
    background: [
      // Classic broadsheet press-color edge spine + fine brass inner rule
      #place(top + left, rect(width: 3.1mm, height: 297mm, fill: sc.fg))
      #place(top + left, dx: 3.1mm, rect(width: 0.45pt, height: 297mm, fill: c-ink))
      #place(top + left, dx: 0.28mm, dy: 30mm, rotate(-90deg, origin: top + left, reflow: false)[
        #text(font: font-mono, size: 4.35pt, weight: "bold", fill: c-white.transparentize(12%), tracking: 0.14em)[
          #inc.id · #upper(inc.severity) · #upper(inc.month.slice(0, 3)) 2026
        ]
      ])
    ],
    header: [
      #grid(
        columns: (1fr, auto, 1fr),
        align: horizon,
        text(font: font-headline, size: 6.9pt, weight: "bold", fill: c-ink, "The AI Incident Chronicle"),
        text(font: font-mono, size: 5.2pt, fill: c-muted, tracking: 0.1em, "◆  SECTION IV · DOSSIER " + code-short + " OF " + str(total-num) + "  ◆"),
        align(right, text(font: font-sans, size: 5.3pt, weight: "bold", fill: sc.fg, tracking: 0.09em, upper(inc.month) + " 2026"))
      )
      #v(2pt)
      #double-rule(top-w: 1.3pt, bot-w: 0.4pt, gap-h: 1.4pt)
    ],
    footer: [
      #line(length: 100%, stroke: 0.75pt + c-ink)
      #v(2.2pt)
      #grid(
        columns: (1fr, auto, 1fr),
        align: horizon,
        text(font: font-mono, size: 5.4pt, fill: c-muted)[#inc.id · #upper(inc.region)],
        text(font: font-headline, size: 5.8pt, style: "italic", fill: c-muted, "Collector's Broadsheet Edition · 2026"),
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
        text(font: font-sans, size: 5.7pt, weight: "bold", fill: sc.fg, tracking: 0.11em, upper(inc.category)),
        text(font: font-mono, size: 5.1pt, fill: c-muted, "FILED · " + upper(inc.month) + " 2026")
      )
      #v(4.5pt)
      #text(font: font-sans, size: 4.8pt, weight: "bold", fill: c-soft, tracking: 0.12em, "01 · INCIDENT HEADLINE")
      #v(1.2pt)
      #set par(leading: 0.24em)
      #text(font: font-headline, size: 18.2pt, weight: "bold", fill: c-ink, tracking: -0.015em, inc.title)
    ]#label(inc.id)

    #v(4.5pt)

    // ── DATELINE / WIRE METADATA STRIP (Fields 02, 03, 04, 07, 09) ─────────
    #double-rule(top-w: 1.0pt, bot-w: 0.4pt, gap-h: 1.4pt)
    #table(
      columns: (1.05fr, 1.12fr, 1.15fr, 1.25fr),
      stroke: (x, y) => (right: if x < 3 { 0.4pt + c-rule } else { none }, bottom: 0.45pt + c-rule),
      inset: (x: 5pt, y: 4.2pt),
      [ #text(font: font-mono, size: 4.9pt, weight: "bold", fill: c-navy, "02 · OCCURRED") #linebreak() #text(font: font-sans, size: 6.2pt, weight: "semibold", fill: c-ink, inc.occ_date) ],
      [ #text(font: font-mono, size: 4.9pt, weight: "bold", fill: c-ochre, "03 · DISCLOSED") #linebreak() #text(font: font-sans, size: 6.2pt, weight: "semibold", fill: c-ink, inc.disc_date) ],
      [ #text(font: font-mono, size: 4.9pt, weight: "bold", fill: c-charcoal, "04 · DATELINE / LOCATION") #linebreak() #text(font: font-sans, size: 6.2pt, weight: "semibold", fill: c-ink, inc.location) ],
      [ #text(font: font-mono, size: 4.9pt, weight: "bold", fill: sc.fg, "05 · SUBCATEGORY") #linebreak() #text(font: font-sans, size: 6.2pt, weight: "semibold", fill: c-ink, inc.subcategory) ],
    )
    #table(
      columns: (1.28fr, 1fr),
      stroke: (x, y) => (right: if x == 0 { 0.4pt + c-rule } else { none }, bottom: 0.9pt + c-ink),
      inset: (x: 5pt, y: 3.8pt),
      [ #text(font: font-mono, size: 4.9pt, weight: "bold", fill: c-charcoal, "07 · PARTIES & AGENCIES: ") #text(font: font-sans, size: 6.25pt, fill: c-ink, inc.actors) ],
      [ #text(font: font-mono, size: 4.9pt, weight: "bold", fill: c-charcoal, "09 · AI SYSTEM: ") #text(font: font-sans, size: 6.25pt, fill: c-ink, inc.ai_system) ],
    )
    #v(7pt)

    // ── TRUE 3-COLUMN BROADSHEET WELL (Auto-Matched Vertical Column Divider!) ──
    #table(
      columns: (2.06fr, 1fr),
      stroke: (x, y) => (right: if x == 0 { 0.5pt + c-rule } else { none }),
      inset: (x: 0pt, y: 0pt),
      // ══ LEFT 2-COLUMN EDITORIAL WELL ════════════════════════════════════
      block(width: 100%, inset: (right: 8.5pt))[
        // Field 08 — Lead Feature with Engraved Press-Ink Initial Block
        #text(font: font-sans, size: 5.3pt, weight: "bold", fill: c-crimson, tracking: 0.11em, "08 · DETAILED INCIDENT REPORT")
        #v(3pt)
        #dropcap-para(inc.description, cap-col: sc.fg, sz: 8.3pt, leading-val: 0.50em, cap-sz: 9.8mm)

        #v(9pt)
        #diamond-rule(col: c-rule-lt, gem-col: sc.fg)
        #v(8pt)

        // Fields 10 & 11 — Crisp Hairline-Separated News Sub-Columns (No Dangling Line!)
        #table(
          columns: (1fr, 1fr),
          stroke: (x, y) => (right: if x == 0 { 0.45pt + c-rule } else { none }),
          inset: (x: 0pt, y: 0pt),
          block(inset: (right: 6.5pt), news-sub("10", "Root Cause & Factors", inc.root_cause, accent: c-ochre, sz: 7.7pt, leading-val: 0.48em)),
          block(inset: (left: 6.5pt), news-sub("11", "How It Occurred (Vector)", inc.how_occurred, accent: c-navy, sz: 7.7pt, leading-val: 0.48em)),
        )

        #v(10pt)

        // Fields 12 & 13 — FT-Style Shaded Editorial Fallout Box
        #block(
          width: 100%,
          fill: sc.bg,
          stroke: (top: 2pt + sc.fg, bottom: 0.8pt + sc.bd),
          inset: (x: 8.5pt, y: 7.5pt),
          breakable: false,
        )[
          #grid(
            columns: (1fr, auto),
            align: horizon,
            text(font: font-sans, size: 5.3pt, weight: "bold", fill: sc.fg, tracking: 0.13em, "THE FALLOUT  ◆  IMPACT & CONSEQUENCES"),
            sev-pips(inc.severity, w: 5.5pt, ht: 2.3pt)
          )
          #v(4.5pt)
          #table(
            columns: (1fr, 1fr),
            stroke: (x, y) => (right: if x == 0 { 0.45pt + sc.bd } else { none }),
            inset: (x: 0pt, y: 0pt),
            block(inset: (right: 6.5pt))[
              #text(font: font-mono, size: 5.2pt, weight: "bold", fill: sc.fg, "12 · IMPACT")
              #v(2pt)
              #set par(leading: 0.47em, justify: true)
              #text(font: font-body, size: 7.65pt, fill: c-ink, inc.impact)
            ],
            block(inset: (left: 6.5pt))[
              #text(font: font-mono, size: 5.2pt, weight: "bold", fill: c-charcoal, "13 · CONSEQUENCES")
              #v(2pt)
              #set par(leading: 0.47em, justify: true)
              #text(font: font-body, size: 7.65pt, fill: c-ink, inc.consequences)
            ],
          )
        ]

        #v(10pt)

        // Fields 14 & 15 — Response & Regulatory Sub-Columns
        #table(
          columns: (1fr, 1fr),
          stroke: (x, y) => (right: if x == 0 { 0.45pt + c-rule } else { none }),
          inset: (x: 0pt, y: 0pt),
          block(inset: (right: 6.5pt), news-sub("14", "Response & Mitigation", inc.response, accent: c-teal, sz: 7.65pt, leading-val: 0.48em)),
          block(inset: (left: 6.5pt), news-sub("15", "Regulatory & Legal", inc.regulatory, accent: c-plum, sz: 7.65pt, leading-val: 0.48em)),
        )

        #v(10pt)

        // 4-Stage Forensic Lifecycle Signal Bar (fills vertical rhythm gloriously!)
        #block(
          width: 100%,
          fill: c-white,
          stroke: (top: 0.8pt + c-ink, bottom: 0.5pt + c-rule, left: 0.4pt + c-rule, right: 0.4pt + c-rule),
          inset: (x: 7pt, y: 5.5pt),
          breakable: false,
        )[
          #text(font: font-mono, size: 4.8pt, weight: "bold", fill: c-muted, tracking: 0.1em, "FORENSIC LIFECYCLE TRACE")
          #v(3pt)
          #grid(
            columns: (auto, 1fr, auto, 1fr, auto, 1fr, auto),
            gutter: 4pt,
            align: horizon,
            [#box(width: 5pt, height: 5pt, radius: 10pt, fill: c-navy) #h(2.5pt) #text(font: font-mono, size: 4.9pt, weight: "bold", fill: c-navy, "01 EVENT")],
            line(length: 100%, stroke: (paint: c-rule, thickness: 0.8pt, dash: "densely-dotted")),
            [#box(width: 5pt, height: 5pt, radius: 10pt, fill: c-ochre) #h(2.5pt) #text(font: font-mono, size: 4.9pt, weight: "bold", fill: c-ochre, "02 DISCLOSED")],
            line(length: 100%, stroke: (paint: c-rule, thickness: 0.8pt, dash: "densely-dotted")),
            [#box(width: 5pt, height: 5pt, radius: 10pt, fill: c-teal) #h(2.5pt) #text(font: font-mono, size: 4.9pt, weight: "bold", fill: c-teal, "03 RESPONSE")],
            line(length: 100%, stroke: (paint: c-rule, thickness: 0.8pt, dash: "densely-dotted")),
            [#box(width: 5pt, height: 5pt, radius: 10pt, fill: sc.fg) #h(2.5pt) #text(font: font-mono, size: 4.9pt, weight: "bold", fill: sc.fg, "04 " + upper(if inc.evidence.starts-with("Verified") { "VERIFIED" } else if inc.evidence.starts-with("Ongoing") { "ONGOING" } else if inc.evidence.starts-with("Research") { "STUDY" } else { "ALLEGED" }))],
          )
        ]

        #v(8pt)

        // Field 17 — Wide Editorial Pull-Quote Callout (Zero Repetition!)
        #block(
          width: 100%,
          fill: c-forest-bg,
          stroke: (top: 1.8pt + c-forest, bottom: 0.6pt + c-forest-bd),
          inset: (x: 8pt, y: 6pt),
          breakable: false,
        )[
          #text(font: font-mono, size: 5.0pt, weight: "bold", fill: c-forest, tracking: 0.1em, "17 · LESSONS LEARNED & PREVENTIVE RECOMMENDATIONS")
          #v(2.5pt)
          #grid(
            columns: (auto, 1fr),
            gutter: 5pt,
            align: top,
            text(font: font-headline, size: 22pt, weight: "bold", fill: c-forest.transparentize(35%), top-edge: "cap-height", "“"),
            [
              #set par(leading: 0.48em)
              #text(font: font-headline, size: 8.3pt, style: "italic", fill: c-ink, inc.lessons)
            ]
          )
        ]
      ],

      // ══ RIGHT PARCHMENT FACTFILE RAIL ═══════════════════════════════════
      block(width: 100%, inset: (left: 8pt))[
        #block(
          width: 100%,
          fill: c-parchment,
          stroke: (top: 2.2pt + c-ink, bottom: 0.8pt + c-ink),
          inset: (x: 7pt, y: 6.5pt),
          breakable: false,
        )[
          #align(center, text(font: font-sans, size: 5.2pt, weight: "bold", fill: c-ink, tracking: 0.14em, "◆  CASE FACTFILE & PLATE  ◆"))
          #v(4pt)

          // Upgraded 27mm Duotone Engraving Vector Plate!
          #category-vignette(inc.category, sc.fg, code-short)

          #v(6.5pt)
          // Field 06 — Severity Press Stamp + 4-Pip Gauge
          #block(width: 100%, fill: c-white, stroke: (top: 1.2pt + sc.fg, bottom: 0.45pt + c-rule, left: 0.45pt + c-rule, right: 0.45pt + c-rule), inset: (x: 6pt, y: 5pt))[
            #grid(
              columns: (1fr, auto),
              align: horizon,
              [
                #text(font: font-mono, size: 4.8pt, weight: "bold", fill: c-muted, "06 · SEVERITY RATING")
                #linebreak()
                #text(font: font-display, size: 16pt, fill: sc.fg, tracking: 0.04em, upper(inc.severity))
              ],
              sev-pips(inc.severity, w: 6.8pt, ht: 3.6pt)
            )
          ]

          #v(6.5pt)
          // Aligned 2-Row Chronology Wire
          #text(font: font-mono, size: 5.0pt, weight: "bold", fill: c-charcoal, tracking: 0.09em, "CHRONOLOGY WIRE")
          #v(3.5pt)
          #grid(
            columns: (8pt, 1fr),
            column-gutter: 4pt,
            row-gutter: 5.5pt,
            align: (center + top, left + top),
            box(inset: (top: 1.5pt), box(width: 4.8pt, height: 4.8pt, radius: 10pt, fill: c-navy)),
            [ #text(font: font-mono, size: 4.6pt, fill: c-navy, weight: "bold", "OCCURRED") #linebreak() #text(font: font-sans, size: 5.65pt, fill: c-ink, inc.occ_date) ],
            box(inset: (top: 1.5pt), box(width: 4.8pt, height: 4.8pt, radius: 10pt, fill: c-ochre)),
            [ #text(font: font-mono, size: 4.6pt, fill: c-ochre, weight: "bold", "PUBLICLY DISCLOSED") #linebreak() #text(font: font-sans, size: 5.65pt, fill: c-ink, inc.disc_date) ],
          )

          #v(6.5pt)
          #line(length: 100%, stroke: 0.5pt + c-rule)
          #v(5.5pt)

          // Field 16 — Current Status Wire Box
          #text(font: font-mono, size: 5.1pt, weight: "bold", fill: c-ink, tracking: 0.08em, "16 · CURRENT STATUS")
          #v(2.5pt)
          #set par(leading: 0.45em, justify: false)
          #text(font: font-body, size: 7.3pt, fill: c-charcoal, inc.status)

          #v(6.5pt)
          // Dossier Classification Quick-Profile (Zero Duplication, Pure Utility!)
          #block(width: 100%, fill: c-white, stroke: (top: 1.2pt + c-ink, bottom: 0.45pt + c-rule, left: 0.45pt + c-rule, right: 0.45pt + c-rule), inset: (x: 6pt, y: 5pt))[
            #text(font: font-mono, size: 4.9pt, weight: "bold", fill: c-ink, tracking: 0.09em, "ARCHIVE PROFILE")
            #v(2.5pt)
            #table(
              columns: (17mm, 1fr),
              stroke: (x, y) => (bottom: if y < 4 { 0.25pt + c-rule-lt } else { none }),
              inset: (x: 0pt, y: 2.3pt),
              text(font: font-mono, size: 4.8pt, fill: c-muted, "REGION"),
              text(font: font-sans, size: 5.4pt, weight: "semibold", fill: c-ink, inc.region),
              text(font: font-mono, size: 4.8pt, fill: c-muted, "COUNTRY"),
              text(font: font-sans, size: 5.4pt, weight: "semibold", fill: c-ink, inc.country),
              text(font: font-mono, size: 4.8pt, fill: c-muted, "EVIDENCE"),
              text(font: font-sans, size: 5.3pt, weight: "semibold", fill: ec.fg, inc.evidence),
              text(font: font-mono, size: 4.8pt, fill: c-muted, "SOURCES"),
              text(font: font-mono, size: 5.4pt, weight: "bold", fill: c-navy, str(inc.sources.len()) + " cited record" + if inc.sources.len() == 1 { "" } else { "s" }),
              text(font: font-mono, size: 4.8pt, fill: c-muted, "FILED"),
              text(font: font-mono, size: 5.4pt, fill: c-charcoal, inc.month + " 2026"),
            )
          ]

          #v(6pt)
          #line(length: 100%, stroke: 0.35pt + c-rule)
          #v(3.5pt)
          #grid(
            columns: (1fr, auto),
            text(font: font-mono, size: 4.65pt, fill: c-muted, "REF · " + inc.id),
            text(font: font-mono, size: 4.65pt, weight: "bold", fill: c-gold, "◆ 2026")
          )
        ]
      ]
    )

    #v(1fr)

    // ── FULL-WIDTH BROADSHEET BIBLIOGRAPHY — FIELD 18 ─────────────────────
    #double-rule(top-w: 1.4pt, bot-w: 0.4pt, gap-h: 1.5pt)
    #v(3.5pt)
    #text(font: font-sans, size: 5.3pt, weight: "bold", fill: c-ink, tracking: 0.1em, "18 · SOURCES, OFFICIAL FILINGS & VERIFICATION RECORD")
    #v(3pt)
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
