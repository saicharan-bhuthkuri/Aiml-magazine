// 2026 Global AI Incident Database — Calm Luxury Editorial Design System v5.0
// Faithful to the Obsidian Navy + Signature Teal + Champagne Gold + Warm Ivory aesthetic.
// Exclusively static installed Windows fonts (zero Typst 0.14.2 warnings).

#let font-display = "Bebas Neue"
#let font-serif   = "Libertinus Serif"
#let font-body    = "Caladea"
#let font-sans    = "Segoe UI"
#let font-mono    = "Consolas"

// ── Signature Reference Palette ─────────────────────────────────────────────
#let c-obsidian   = rgb("#0A1420")   // Deep abyssal navy (cover, dark stat bars)
#let c-obsidian-2 = rgb("#122133")
#let c-ivory      = rgb("#FAF9F5")   // Serene warm ivory page canvas
#let c-white      = rgb("#FFFFFF")
#let c-ink        = rgb("#16202B")   // Deep editorial ink
#let c-charcoal   = rgb("#374151")
#let c-muted      = rgb("#6B7280")
#let c-soft       = rgb("#9CA3AF")
#let c-ghost      = rgb("#E5E2DA")   // Oversized faded page numerals
#let c-rule       = rgb("#DDD9D0")   // Whisper-thin hairlines

// Core Spot Accents (Teal + Champagne Gold!)
#let c-teal       = rgb("#138A82")
#let c-teal-lt    = rgb("#24B0A6")
#let c-teal-bg    = rgb("#ECF6F5")
#let c-teal-bd    = rgb("#C5E3E0")

#let c-gold       = rgb("#BE953F")
#let c-gold-lt    = rgb("#D9B664")
#let c-gold-bg    = rgb("#FBF6EA")
#let c-gold-bd    = rgb("#E8D5AA")

// Harmonized Soft Card Tints (exact Image 4 feel!)
#let c-slate-bg   = rgb("#EFF3F6")
#let c-slate-bd   = rgb("#CFD8E0")
#let c-warm-bg    = rgb("#F5F2EC")
#let c-warm-bd    = rgb("#DFD9CE")

// Harmonized Severity Tones
#let c-crit       = rgb("#A12626")
#let c-crit-bg    = rgb("#FAEEEC")
#let c-crit-bd    = rgb("#E5C2BE")

#let c-high       = rgb("#B07D20")
#let c-high-bg    = rgb("#FBF5E8")
#let c-high-bd    = rgb("#E6D2A3")

#let c-med        = rgb("#138A82")
#let c-med-bg     = rgb("#ECF6F5")
#let c-med-bd     = rgb("#C2DFDC")

#let c-low        = rgb("#3A6B5C")
#let c-low-bg     = rgb("#EDF5F2")
#let c-low-bd     = rgb("#C2DBD2")

// ── Lookups ─────────────────────────────────────────────────────────────────
#let sev-colors(sev) = {
  if sev == "Critical" {
    (fg: c-crit, bg: c-crit-bg, bd: c-crit-bd, lvl: 4, dark-fg: rgb("#FCA5A5"))
  } else if sev == "High" {
    (fg: c-high, bg: c-high-bg, bd: c-high-bd, lvl: 3, dark-fg: c-gold-lt)
  } else if sev == "Medium" {
    (fg: c-med, bg: c-med-bg, bd: c-med-bd, lvl: 2, dark-fg: c-teal-lt)
  } else {
    (fg: c-low, bg: c-low-bg, bd: c-low-bd, lvl: 1, dark-fg: rgb("#99D1BE"))
  }
}

#let status-colors(ev) = {
  if ev.starts-with("Verified") {
    (fg: c-teal, bg: c-teal-bg, bd: c-teal-bd)
  } else if ev.starts-with("Ongoing") {
    (fg: rgb("#5C4B8A"), bg: rgb("#F2EFF8"), bd: rgb("#D3CAE6"))
  } else if ev.starts-with("Allegation") or ev.starts-with("Preliminary") {
    (fg: c-high, bg: c-gold-bg, bd: c-gold-bd)
  } else {
    (fg: rgb("#2B5C7E"), bg: c-slate-bg, bd: c-slate-bd)
  }
}

// ── Core Reference Components ───────────────────────────────────────────────
#let pill(txt, fg, bg, bd, sz: 5.2pt, r: 6pt) = {
  box(
    fill: bg,
    stroke: 0.6pt + bd,
    radius: r,
    inset: (x: 5.5pt, y: 2pt),
    text(font: font-sans, size: sz, weight: "bold", fill: fg, tracking: 0.08em, txt)
  )
}

#let sev-dot(sev, sz: 4.6pt) = {
  box(width: sz, height: sz, radius: 10pt, fill: sev-colors(sev).fg)
}

#let sev-pips(sev, w: 8pt, ht: 3pt, dark: false) = {
  let sc = sev-colors(sev)
  grid(
    columns: (w, w, w, w),
    gutter: 2pt,
    ..range(1, 5).map(i => {
      let col = if i <= sc.lvl {
        if dark { sc.dark-fg } else { sc.fg }
      } else {
        if dark { rgb("#25364C") } else { c-rule }
      }
      box(width: w, height: ht, radius: 0.8pt, fill: col)
    })
  )
}

// Signature Reference Drop Cap (Clean Tall Teal/Accent Letter — NO Heavy Box!)
#let dropcap-para(body-txt, cap-col: c-teal, sz: 7.9pt, leading-val: 0.50em) = {
  let first = body-txt.slice(0, 1)
  let rest  = body-txt.slice(1)
  grid(
    columns: (auto, 1fr),
    gutter: 4.5pt,
    align: top,
    box(inset: (top: 1pt, right: 1pt))[
      #text(font: font-serif, size: 28pt, weight: "bold", fill: cap-col, top-edge: "cap-height", bottom-edge: "baseline", first)
    ],
    [
      #set par(leading: leading-val, justify: true)
      #text(font: font-body, size: sz, fill: c-ink, rest)
    ]
  )
}

// Signature Soft Tinted Top-Ruled Feature Card (EXACT Image 4 Card!)
#let tint-card(kicker, body-txt, bg: c-teal-bg, accent: c-teal, bd: c-teal-bd, sz: 7.4pt, pad-y: 7pt, title-txt: none) = {
  block(
    width: 100%,
    fill: bg,
    stroke: (top: 1.8pt + accent, left: 0.45pt + bd, right: 0.45pt + bd, bottom: 0.45pt + bd),
    radius: (bottom: 2pt),
    inset: (x: 9pt, y: pad-y),
    breakable: false,
  )[
    #text(font: font-sans, size: 5.3pt, weight: "bold", fill: accent, tracking: 0.1em, upper(kicker))
    #if title-txt != none {
      v(2pt)
      text(font: font-serif, size: 9.8pt, weight: "bold", fill: c-ink, title-txt)
    }
    #v(2.8pt)
    #set par(leading: 0.48em, justify: false)
    #text(font: font-body, size: sz, fill: c-charcoal, body-txt)
  ]
}

// Signature Pull-Quote Card (White/Soft Ivory + Left Teal/Gold Bar — EXACT Images 2, 3, 4!)
#let quote-card(quote-txt, attrib-txt, accent: c-teal, bg: rgb("#F4F3EE"), sz: 8.6pt, pad-y: 7.5pt) = {
  block(
    width: 100%,
    fill: bg,
    stroke: (left: 2.6pt + accent),
    inset: (x: 11pt, y: pad-y),
    breakable: false,
  )[
    #set par(leading: 0.48em)
    #text(font: font-serif, size: sz, style: "italic", weight: "bold", fill: c-ink, quote-txt)
    #if attrib-txt != "" {
      v(3pt)
      text(font: font-sans, size: 5.3pt, weight: "bold", fill: accent, tracking: 0.1em, "— " + upper(attrib-txt))
    }
  ]
}

// Signature Reference Page Opener (Short Dash + Gold/Teal Kicker + Serif Title + Giant Faded Numeral!)
#let page-opener(kicker, title-txt, subtitle-txt, ghost-num, accent: c-teal, kicker-col: c-teal) = {
  block(width: 100%, below: 7pt, breakable: false)[
    #place(top + right, dx: 0pt, dy: -2pt, text(
      font: font-display, size: 42pt, fill: c-ghost, ghost-num
    ))
    #grid(
      columns: (11pt, auto),
      gutter: 5pt,
      align: horizon,
      line(length: 100%, stroke: 1.3pt + kicker-col),
      text(font: font-sans, size: 5.8pt, weight: "bold", fill: kicker-col, tracking: 0.12em, upper(kicker))
    )
    #v(2.5pt)
    #block(width: 86%)[
      #set par(leading: 0.28em)
      #text(font: font-serif, size: 20.5pt, weight: "bold", fill: c-ink, title-txt)
    ]
    #if subtitle-txt != none {
      v(2.5pt)
      block(width: 88%)[
        #set par(leading: 0.44em)
        #text(font: font-sans, size: 7.4pt, fill: c-muted, subtitle-txt)
      ]
    }
    #v(5pt)
    #line(length: 15mm, stroke: 1.8pt + accent)
  ]
}

// ── Clean Reference Charts (Obsidian + Teal + Champagne Gold + Crimson!) ────
#let hbar-chart(rows, max-val: none, label-w: 52mm, row-h: 11pt, gap-v: 3.2pt) = {
  let mx = if max-val == none { calc.max(..rows.map(r => r.val), 1) } else { max-val }
  block(width: 100%)[
    #for r in rows {
      let col = if "color" in r { r.color } else { c-teal }
      let frac = calc.max(0.015, r.val / mx)
      grid(
        columns: (label-w, 1fr, 23mm),
        gutter: 6pt,
        align: horizon,
        text(font: font-sans, size: 6.7pt, weight: "semibold", fill: c-ink, r.label),
        box(width: 100%, height: row-h, fill: c-warm-bg, radius: 1pt)[
          #place(left + horizon, dx: 25%, line(start: (0pt, -row-h / 2), end: (0pt, row-h / 2), stroke: 0.35pt + c-white))
          #place(left + horizon, dx: 50%, line(start: (0pt, -row-h / 2), end: (0pt, row-h / 2), stroke: 0.35pt + c-white))
          #place(left + horizon, dx: 75%, line(start: (0pt, -row-h / 2), end: (0pt, row-h / 2), stroke: 0.35pt + c-white))
          #place(left + horizon, box(width: frac * 100%, height: row-h, fill: col, radius: 1pt))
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
    stroke: (top: 1.8pt + c-obsidian, bottom: 0.6pt + c-rule, left: 0.4pt + c-rule, right: 0.4pt + c-rule),
    radius: (bottom: 2pt),
    inset: (x: 10pt, y: 7pt),
  )[
    #box(width: 100%, height: chart-h + 18mm)[
      #for tick in (0, 2, 4, 6, 8) {
        let frac = tick / mx
        let gy = chart-h * (1 - frac) + 7.5mm
        place(top + left, dx: 6mm, dy: gy, line(length: 100% - 6mm, stroke: if tick == 0 { 0.7pt + c-obsidian } else { 0.35pt + c-rule }))
        place(top + left, dx: 0mm, dy: gy - 1.7mm, text(font: font-mono, size: 5.0pt, fill: c-muted, str(tick)))
      }
      #if mean-val != none {
        let my = chart-h * (1 - mean-val / mx) + 7.5mm
        place(top + left, dx: 6mm, dy: my, line(length: 100% - 6mm, stroke: (paint: c-gold, thickness: 0.9pt, dash: "dashed")))
        place(top + left, dx: 121mm, dy: my - 5.2mm, box(fill: c-white, stroke: 0.45pt + c-gold-bd, radius: 2pt, inset: (x: 3.5pt, y: 1pt))[
          #text(font: font-mono, size: 4.9pt, weight: "bold", fill: c-gold, "MEAN " + str(mean-val) + " / MO")
        ])
      }
      #place(bottom + left, dx: 6mm, dy: -1.5mm, block(width: 100% - 6mm)[
        #grid(
          columns: (1fr,) * items.len(),
          gutter: 5pt,
          align: bottom + center,
          ..items.map(it => {
            let bh = calc.max(2.5mm, (it.val / mx) * chart-h)
            let col = if "color" in it { it.color } else { c-teal }
            block(width: 100%)[
              #align(center)[
                #box(fill: c-white, outset: (x: 1.5pt, y: 0.8pt), inset: (x: 1.5pt, y: 0.5pt))[
                  #text(font: font-mono, size: 6.4pt, weight: "bold", fill: c-ink, str(it.val))
                ]
                #v(1.6pt)
                #box(width: 68%, height: bh, fill: col, radius: (top: 1.2pt))
                #v(2.0pt)
                #line(length: 100%, stroke: 0.65pt + c-obsidian)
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

// ── Category → Unique 4K Archival Concept Illustration Lookup (11 of 11 Distinct!)
#let category-art(cat) = {
  if cat == "Cybersecurity & Supply Chain" { "assets/cat_cyber.jpg" }
  else if cat == "Autonomous Agent Failure" { "assets/feature_nodes.jpg" }
  else if cat == "Misinformation & Synthetic Media" { "assets/prisms.jpg" }
  else if cat == "Legal, Judicial & Regulatory" { "assets/cat_privacy.jpg" }
  else if cat == "Privacy, Data Leaks & Surveillance" { "assets/cat_privacy_waves.jpg" }
  else if cat == "Safety, Ethics & Physical Harm" { "assets/cat_safety.jpg" }
  else if cat == "Healthcare & Clinical AI" { "assets/cat_health.jpg" }
  else if cat == "Corporate, Policy & Governance" { "assets/cat_gov.jpg" }
  else if cat == "Bias, Discrimination & Labor" { "assets/cat_labor.jpg" }
  else if cat == "Hallucination & System Malfunction" { "assets/rings.jpg" }
  else { "assets/cover_art.jpg" } // IP, Copyright & Training Data
}

#let category-caption(cat) = {
  if cat == "Cybersecurity & Supply Chain" { "Silicon pathways & intrusion telemetry" }
  else if cat == "Autonomous Agent Failure" { "Interconnected autonomous agent nodes" }
  else if cat == "Misinformation & Synthetic Media" { "Optical prisms refracting synthetic media" }
  else if cat == "Legal, Judicial & Regulatory" { "Architectural balance, rings & legal shield" }
  else if cat == "Privacy, Data Leaks & Surveillance" { "Layered data-stream contour horizons" }
  else if cat == "Safety, Ethics & Physical Harm" { "Embodied autonomous robotics & control mesh" }
  else if cat == "Healthcare & Clinical AI" { "Crystalline biomedical helix & diagnostics" }
  else if cat == "Corporate, Policy & Governance" { "Institutional governance atrium & oversight" }
  else if cat == "Bias, Discrimination & Labor" { "Automated workplace & evaluation studio" }
  else if cat == "Hallucination & System Malfunction" { "Interlocking optical reasoning loops" }
  else { "Intertwined glass & brass archival ribbons" }
}

// ── Shared Sources Footer (Field 18) ────────────────────────────────────────
#let dossier-sources(inc, pad-y: 5.5pt) = {
  block(
    width: 100%,
    fill: c-white,
    stroke: (top: 1.4pt + c-gold, left: 0.45pt + c-rule, right: 0.45pt + c-rule, bottom: 0.45pt + c-rule),
    inset: (x: 9pt, y: pad-y),
    breakable: false,
  )[
    #grid(
      columns: (auto, 1fr),
      gutter: 8pt,
      align: top,
      pill("18 · SOURCES", c-gold, c-gold-bg, c-gold-bd, sz: 4.6pt, r: 8pt),
      [
        #for (si, src) in inc.sources.enumerate() {
          grid(
            columns: (8pt, 1fr),
            gutter: 3.5pt,
            align: top,
            text(font: font-mono, size: 5.0pt, weight: "bold", fill: c-teal, "0" + str(si + 1)),
            [
              #text(font: font-sans, size: 5.7pt, weight: "bold", fill: c-ink)[#src.pub]
              #text(font: font-sans, size: 5.55pt, fill: c-muted)[ — #src.title ]
              #link(src.url)[#text(font: font-mono, size: 5.05pt, fill: c-teal, underline(src.url))]
            ]
          )
          if si < inc.sources.len() - 1 {
            v(1.4pt)
            line(length: 100%, stroke: 0.25pt + rgb("#ECEAE3"))
            v(1.4pt)
          }
        }
        #v(2pt)
        #text(font: font-sans, size: 4.75pt, style: "italic", fill: c-muted)[
          Verification note: #inc.evidence_note Missing attributes marked "Not publicly disclosed."
        ]
      ]
    )
  ]
}

// ── Shared Compact 4-Col Metadata Strip (Fields 02, 03, 04, Region) ─────────
#let dossier-meta-strip(inc, accent: c-teal) = {
  block(
    width: 100%,
    fill: rgb("#F6F4EE"),
    stroke: (left: 2pt + accent, top: 0.35pt + c-rule, right: 0.35pt + c-rule, bottom: 0.35pt + c-rule),
    inset: (x: 8pt, y: 3.6pt),
    radius: (right: 1.5pt),
  )[
    #grid(
      columns: (1.05fr, 0.4pt, 1.05fr, 0.4pt, 1.25fr, 0.4pt, 0.72fr),
      gutter: 6pt,
      align: horizon,
      [ #text(font: font-mono, size: 4.15pt, weight: "bold", fill: c-gold, tracking: 0.08em, "02 · OCCURRED") #linebreak() #text(font: font-sans, size: 5.15pt, fill: c-ink, inc.occ_date) ],
      line(angle: 90deg, length: 5.5mm, stroke: 0.35pt + c-rule),
      [ #text(font: font-mono, size: 4.15pt, weight: "bold", fill: c-teal, tracking: 0.08em, "03 · DISCLOSED") #linebreak() #text(font: font-sans, size: 5.15pt, fill: c-ink, inc.disc_date) ],
      line(angle: 90deg, length: 5.5mm, stroke: 0.35pt + c-rule),
      [ #text(font: font-mono, size: 4.15pt, weight: "bold", fill: c-obsidian, tracking: 0.08em, "04 · LOCATION") #linebreak() #text(font: font-sans, size: 5.15pt, fill: c-ink, inc.location) ],
      line(angle: 90deg, length: 5.5mm, stroke: 0.35pt + c-rule),
      [ #text(font: font-mono, size: 4.15pt, weight: "bold", fill: c-muted, tracking: 0.08em, "REGION") #linebreak() #text(font: font-sans, size: 5.15pt, weight: "semibold", fill: c-charcoal, inc.region) ],
    )
  ]
}

// ── Shared 4-KPI Dark Obsidian Banner (Exact Image 2 & Image 3 Signature!) ──
#let dossier-kpi-bar(inc, sc, ec) = {
  block(width: 100%, fill: c-obsidian, radius: 2.5pt, inset: (x: 10pt, y: 7pt), breakable: false)[
    #grid(
      columns: (1fr, 0.45pt, 1fr, 0.45pt, 1fr, 0.45pt, 1fr),
      gutter: 6pt,
      align: center + horizon,
      [ #text(font: font-display, size: 17pt, top-edge: "cap-height", bottom-edge: "baseline", fill: sc.dark-fg, upper(if inc.severity == "Critical" { "CRIT" } else { inc.severity })) #linebreak() #text(font: font-mono, size: 4.1pt, fill: rgb("#CBD5E1"), "06 · SEVERITY") ],
      line(angle: 90deg, length: 8.5mm, stroke: 0.35pt + rgb("#26384E")),
      [ #text(font: font-display, size: 17pt, top-edge: "cap-height", bottom-edge: "baseline", fill: c-teal-lt, upper(inc.month.slice(0, 3)) + " '26") #linebreak() #text(font: font-mono, size: 4.1pt, fill: rgb("#CBD5E1"), "TIMELINE") ],
      line(angle: 90deg, length: 8.5mm, stroke: 0.35pt + rgb("#26384E")),
      [ #text(font: font-display, size: 17pt, top-edge: "cap-height", bottom-edge: "baseline", fill: c-gold-lt, str(inc.sources.len())) #linebreak() #text(font: font-mono, size: 4.1pt, fill: rgb("#CBD5E1"), "SOURCES CITED") ],
      line(angle: 90deg, length: 8.5mm, stroke: 0.35pt + rgb("#26384E")),
      [ #text(font: font-display, size: 14pt, top-edge: "cap-height", bottom-edge: "baseline", fill: c-white, if inc.region == "Global / Multi-Region" { "GLOBAL" } else if inc.region == "North America" { "N. AMER." } else if inc.region == "Asia-Pacific" { "APAC" } else if inc.region == "Middle East" { "M. EAST" } else { upper(inc.region) }) #linebreak() #text(font: font-mono, size: 4.1pt, fill: rgb("#CBD5E1"), "REGION") ],
    )
  ]
}

// ── Shared Minimal Opener for Archetypes A, B, C, E ─────────────────────────
#let dossier-opener(inc, code-short, sc, ec, kicker-col: c-teal, bar-col: c-teal, layout-tag: "") = [
  #block(width: 100%, breakable: false)[
    #place(top + right, dx: 0pt, dy: -4pt, text(font: font-display, size: 42pt, fill: c-ghost, code-short))
    #grid(
      columns: (12pt, auto, auto, auto, auto),
      gutter: 5.5pt,
      align: horizon,
      line(length: 100%, stroke: 1.4pt + kicker-col),
      text(font: font-sans, size: 5.3pt, weight: "bold", fill: kicker-col, tracking: 0.12em, "DOSSIER · " + inc.id),
      pill(upper(inc.evidence), ec.fg, ec.bg, ec.bd, sz: 4.4pt),
      pill(upper(inc.severity), sc.fg, sc.bg, sc.bd, sz: 4.4pt),
      if layout-tag != "" { text(font: font-mono, size: 4.1pt, fill: c-soft, tracking: 0.08em, layout-tag) } else { box() },
    )
    #v(2.8pt)
    #block(width: 87%)[
      #set par(leading: 0.25em)
      #text(font: font-serif, size: 16.4pt, weight: "bold", fill: c-ink, inc.title)
    ]
    #v(3.5pt)
    #line(length: 15mm, stroke: 1.8pt + bar-col)
  ]#label(inc.id)
]

// ── 5-ARCHETYPE NEWSPAPER-MAGAZINE DOSSIER ENGINE (PP. 9–58 · ZERO REPEATS!) ─
#let incident-page(inc, idx-num, total-num) = {
  let sc = sev-colors(inc.severity)
  let ec = status-colors(inc.evidence)
  let code-short = inc.id.replace("INC-2026-", "")
  let art-path = if "image" in inc and inc.image != none and inc.image != "" { inc.image } else { category-art(inc.category) }
  let art-cap = if "image_caption" in inc and inc.image_caption != none and inc.image_caption != "" { inc.image_caption } else { category-caption(inc.category) }
  let variant = calc.rem(idx-num - 1, 5)
  let back-idx = if idx-num <= 25 { "pg-04" } else { "pg-05" }
  let prev-id = if idx-num > 1 { "INC-2026-" + if idx-num - 1 < 10 { "00" } else if idx-num - 1 < 100 { "0" } else { "" } + str(idx-num - 1) } else { none }
  let next-id = if idx-num < total-num { "INC-2026-" + if idx-num + 1 < 10 { "00" } else if idx-num + 1 < 100 { "0" } else { "" } + str(idx-num + 1) } else { none }
  let prog-frac = idx-num / total-num
  let arch-name = ("FEATURE BRIEF", "FORENSIC RAIL", "SHOWCASE GRID", "BROADSHEET", "FIELD DOSSIER").at(variant)

  page(
    paper: "a4",
    margin: (top: 11mm, bottom: 10.5mm, left: 13mm, right: 13mm),
    fill: c-ivory,
    background: [
      #place(top + left, rect(width: 2.2mm, height: 297mm, fill: sc.fg))
    ],
    header: [
      #grid(
        columns: (1fr, auto),
        align: horizon,
        text(font: font-sans, size: 5.3pt, weight: "bold", fill: c-teal, tracking: 0.14em)[
          INCIDENT #text(fill: c-gold, "●") #upper(inc.category)
        ],
        text(font: font-sans, size: 5.1pt, fill: c-muted, tracking: 0.1em)[
          #arch-name · #upper(inc.month) 2026 · #inc.id
        ]
      )
      #v(2.5pt)
      #line(length: 100%, stroke: 0.45pt + c-rule)
    ],
    footer: [
      #box(width: 100%, height: 0.9pt, fill: c-rule)[
        #place(left, rect(width: prog-frac * 100%, height: 0.9pt, fill: c-teal))
      ]
      #v(3pt)
      #grid(
        columns: (1fr, auto, auto),
        gutter: 10pt,
        align: horizon,
        text(font: font-sans, size: 5.3pt, fill: c-muted)[
          2026 Global AI Incident Database · Dossier #code-short of #str(total-num)
        ],
        text(font: font-mono, size: 4.8pt, fill: c-muted)[
          #if prev-id != none { link(label(prev-id), text(fill: c-teal, "← #" + prev-id.replace("INC-2026-", ""))) } else { text(fill: c-soft, "← START") }
          #h(5pt) #text(fill: c-rule, "|") #h(5pt)
          #link(label(back-idx), text(fill: c-gold, weight: "bold", "INDEX"))
          #h(5pt) #text(fill: c-rule, "|") #h(5pt)
          #if next-id != none { link(label(next-id), text(fill: c-teal, "#" + next-id.replace("INC-2026-", "") + " →")) } else { text(fill: c-soft, "END →") }
        ],
        text(font: font-mono, size: 6.0pt, weight: "bold", fill: c-ink)[
          #text(fill: c-gold, "— ") #context [PAGE #counter(page).display("1 of 1", both: true)]
        ]
      )
    ]
  )[
    #if variant == 0 {
      // ═══════════════════════════════════════════════════════════════════
      // ARCHETYPE A — EDITORIAL FEATURE ARTICLE (Full-Page TinyML Balance!)
      // ═══════════════════════════════════════════════════════════════════
      dossier-opener(inc, code-short, sc, ec, kicker-col: c-gold, bar-col: c-gold)
      v(3pt)
      text(font: font-sans, size: 5.6pt, fill: c-muted)[
        *BYLINE:* Global Forensic Desk #h(5pt) #text(fill: c-gold, "·") #h(5pt) *05:* #inc.subcategory #h(5pt) #text(fill: c-gold, "·") #h(5pt) *02:* #inc.occ_date
      ]
      v(6pt)
      block(width: 100%, fill: c-white, stroke: 0.5pt + c-rule, inset: 2.6pt, radius: 1.5pt)[
        #image(art-path, width: 100%, height: 42mm, fit: "cover")
      ]
      v(2pt)
      grid(
        columns: (1fr, auto),
        text(font: font-sans, size: 4.8pt, style: "italic", fill: c-muted, "Archival concept illustration (" + art-cap + ") — Not a photograph of the incident."),
        text(font: font-mono, size: 4.5pt, weight: "bold", fill: c-gold, "FIG. " + code-short + " · FEATURE ART")
      )
      v(1fr)
      grid(
        columns: (1.58fr, 1fr),
        gutter: 11pt,
        [
          #dropcap-para(inc.description, cap-col: c-gold, sz: 8.15pt, leading-val: 0.51em)
          #v(7pt)
          #text(font: font-sans, size: 5.3pt, weight: "bold", fill: c-teal, tracking: 0.09em, "11 · HOW IT OCCURRED")
          #v(2.5pt)
          #set par(leading: 0.49em, justify: true)
          #text(font: font-body, size: 7.75pt, fill: c-charcoal, inc.how_occurred)
          #v(6.5pt)
          #text(font: font-sans, size: 5.3pt, weight: "bold", fill: c-low, tracking: 0.09em, "14 · RESPONSE & MITIGATION")
          #v(2.5pt)
          #text(font: font-body, size: 7.65pt, fill: c-charcoal, inc.response)
        ],
        [
          #block(width: 100%, fill: c-slate-bg, stroke: (top: 1.8pt + c-teal, left: 0.4pt + c-slate-bd, right: 0.4pt + c-slate-bd, bottom: 0.4pt + c-slate-bd), inset: (x: 9pt, y: 7.5pt))[
            #text(font: font-sans, size: 5.0pt, weight: "bold", fill: c-teal, tracking: 0.1em, "CASE PROFILE")
            #v(4pt)
            #set par(leading: 0.52em)
            #text(font: font-mono, size: 5.1pt, fill: c-ink)[
              *03 Disclosed:* #inc.disc_date\
              *04 Location:* #inc.location\
              *Region:* #inc.region\
              *07 Actors:* #inc.actors\
              *09 System:* #inc.ai_system
            ]
          ]
          #v(7.5pt)
          #block(width: 100%, fill: c-gold-bg, stroke: (top: 1.8pt + c-gold, left: 0.4pt + c-gold-bd, right: 0.4pt + c-gold-bd, bottom: 0.4pt + c-gold-bd), inset: (x: 9pt, y: 7.5pt))[
            #text(font: font-sans, size: 5.0pt, weight: "bold", fill: c-high, tracking: 0.1em, "06 · SEVERITY & VECTOR GAUGE")
            #v(5pt)
            #grid(
              columns: (1fr, 1fr, 1fr, 1fr),
              gutter: 4.5pt,
              align: bottom + center,
              ..(("LOW", 1, c-low), ("MED", 2, c-teal), ("HIGH", 3, c-gold), ("CRIT", 4, c-crit)).map(((lbl, lvl, col)) => [
                #box(width: 100%, height: (lvl * 4.2mm), fill: if lvl <= sc.lvl { col } else { rgb("#E5E0D5") }, radius: (top: 1.2pt))
                #v(2pt)
                #text(font: font-mono, size: 4.3pt, weight: if lvl == sc.lvl { "bold" } else { "regular" }, fill: if lvl == sc.lvl { c-ink } else { c-muted }, lbl)
              ])
            )
          ]
        ]
      )
      v(1fr)
      grid(
        columns: (1fr, 1fr, 1fr),
        gutter: 7pt,
        tint-card("10 · Root Cause", inc.root_cause, bg: c-gold-bg, accent: c-gold, bd: c-gold-bd, sz: 7.1pt, pad-y: 6.5pt),
        tint-card("12 · Impact Assessment", inc.impact, bg: sc.bg, accent: sc.fg, bd: sc.bd, sz: 7.1pt, pad-y: 6.5pt),
        tint-card("13 · Consequences", inc.consequences, bg: c-slate-bg, accent: c-obsidian, bd: c-slate-bd, sz: 7.1pt, pad-y: 6.5pt),
      )
      v(6pt)
      grid(
        columns: (1fr, 1fr),
        gutter: 7pt,
        tint-card("15 · Regulatory & Litigation", inc.regulatory, bg: c-warm-bg, accent: rgb("#5C4B8A"), bd: c-warm-bd, sz: 7.15pt, pad-y: 6pt),
        block(width: 100%, fill: c-obsidian, stroke: (left: 2.4pt + c-teal-lt), radius: (right: 1.5pt), inset: (x: 9pt, y: 6pt))[
          #text(font: font-mono, size: 4.8pt, weight: "bold", fill: c-teal-lt, tracking: 0.09em, "16 · CURRENT STATUS")
          #v(2pt)
          #set par(leading: 0.44em)
          #text(font: font-body, size: 7.15pt, fill: rgb("#E5E9F0"), inc.status)
        ]
      )
      v(1fr)
      quote-card("“" + inc.lessons + "”", "17 · Lessons Learned & Preventive Recommendations", accent: c-teal, bg: rgb("#F3F2EC"), sz: 8.15pt, pad-y: 6.5pt)
      v(6pt)
      dossier-kpi-bar(inc, sc, ec)
      v(1fr)
      dossier-sources(inc, pad-y: 5.5pt)
    } else if variant == 1 {
      // ═══════════════════════════════════════════════════════════════════
      // ARCHETYPE B — CHRONOLOGICAL FORENSIC RAIL (Full-Page Workshops!)
      // ═══════════════════════════════════════════════════════════════════
      dossier-opener(inc, code-short, sc, ec, kicker-col: c-teal, bar-col: c-teal)
      v(5pt)
      block(width: 100%, fill: c-white, stroke: 0.5pt + c-rule, inset: 2.6pt, radius: 1.5pt)[
        #image(art-path, width: 100%, height: 39mm, fit: "cover")
      ]
      v(2pt)
      grid(
        columns: (1fr, auto),
        text(font: font-sans, size: 4.75pt, style: "italic", fill: c-muted, "Archival concept illustration (" + art-cap + ") — Not a photograph of the incident."),
        text(font: font-mono, size: 4.5pt, weight: "bold", fill: c-teal, "FIG. " + code-short + " · FORENSIC TIMELINE")
      )
      v(6.5pt)
      dossier-meta-strip(inc, accent: c-gold)
      v(1fr)
      for (idx-r, (tag-big, tag-sub, tag-col, r-title, r-badge, r-body)) in (
        ("08", "INCIDENT", c-teal, "Detailed Incident Report", inc.subcategory, inc.description),
        ("10", "ROOT CAUSE", c-gold, "Root Cause & Contributing Factors", "TECHNICAL FACTORS", inc.root_cause),
        ("11", "VECTOR", c-teal, "How the Incident Occurred", inc.region, inc.how_occurred),
        ("12", "IMPACT", sc.fg, "Verified Impact & Consequences", inc.severity, inc.impact + " " + inc.consequences),
        ("14", "RESPONSE", c-low, "Mitigation, Regulation & Status", inc.evidence, inc.response + "  ·  " + inc.regulatory + "  ·  Status: " + inc.status),
      ).enumerate() {
        block(width: 100%, breakable: false)[
          #grid(
            columns: (22mm, 1fr),
            gutter: 10pt,
            align: top,
            [
              #text(font: font-display, size: 17pt, top-edge: "cap-height", bottom-edge: "baseline", fill: tag-col, tag-big)
              #linebreak()
              #text(font: font-mono, size: 4.4pt, fill: c-muted, tracking: 0.06em, tag-sub)
            ],
            [
              #grid(
                columns: (1fr, auto),
                gutter: 6pt,
                align: horizon,
                text(font: font-serif, size: 9.2pt, weight: "bold", fill: c-ink, r-title),
                box(fill: c-obsidian, radius: 5pt, inset: (x: 5.5pt, y: 1.8pt))[
                  #text(font: font-mono, size: 4.1pt, weight: "bold", fill: c-white, upper(r-badge))
                ]
              )
              #v(2.5pt)
              #set par(leading: 0.47em)
              #text(font: font-body, size: 7.45pt, fill: c-charcoal, r-body)
            ]
          )
        ]
        if idx-r < 4 {
          v(4.2pt)
          line(length: 100%, stroke: 0.4pt + c-rule)
          v(4.2pt)
        }
      }
      v(1fr)
      dossier-kpi-bar(inc, sc, ec)
      v(6pt)
      quote-card("“" + inc.lessons + "”", "17 · Lessons Learned & Preventive Recommendations", accent: c-gold, bg: c-gold-bg, sz: 8.0pt, pad-y: 6.5pt)
      v(1fr)
      dossier-sources(inc, pad-y: 5.5pt)
    } else if variant == 2 {
      // ═══════════════════════════════════════════════════════════════════
      // ARCHETYPE C — SHOWCASE SPREAD (Full-Page Trinity AI Summit!)
      // ═══════════════════════════════════════════════════════════════════
      dossier-opener(inc, code-short, sc, ec, kicker-col: c-teal, bar-col: c-teal)
      v(5pt)
      block(width: 100%, fill: c-white, stroke: 0.5pt + c-rule, inset: 2.6pt, radius: 1.5pt)[
        #image(art-path, width: 100%, height: 47mm, fit: "cover")
      ]
      v(2pt)
      grid(
        columns: (1fr, auto),
        text(font: font-sans, size: 4.75pt, style: "italic", fill: c-muted, "Archival concept illustration (" + art-cap + ") — Not a photograph of the incident."),
        text(font: font-mono, size: 4.5pt, weight: "bold", fill: c-teal, "FIG. " + code-short + " · SHOWCASE VIEW")
      )
      v(1fr)
      grid(
        columns: (1fr, 1fr),
        column-gutter: 8pt,
        row-gutter: 7.5pt,
        tint-card("10 · Root Cause & Factors", inc.root_cause, bg: c-teal-bg, accent: c-teal, bd: c-teal-bd, sz: 7.45pt, pad-y: 8.5pt),
        tint-card("11 · How It Occurred", inc.how_occurred, bg: c-gold-bg, accent: c-gold, bd: c-gold-bd, sz: 7.45pt, pad-y: 8.5pt),
        tint-card("12 · Impact Assessment", inc.impact, bg: c-slate-bg, accent: c-obsidian, bd: c-slate-bd, sz: 7.45pt, pad-y: 8.5pt),
        tint-card("13 · Financial & Legal Impact", inc.consequences, bg: c-warm-bg, accent: sc.fg, bd: c-warm-bd, sz: 7.45pt, pad-y: 8.5pt),
      )
      v(1fr)
      dossier-kpi-bar(inc, sc, ec)
      v(1fr)
      block(width: 100%, fill: c-white, stroke: (top: 1.6pt + c-obsidian, left: 0.45pt + c-rule, right: 0.45pt + c-rule, bottom: 0.45pt + c-rule), inset: (x: 10pt, y: 8.5pt))[
        #grid(
          columns: (1fr, auto),
          text(font: font-sans, size: 5.0pt, weight: "bold", fill: c-teal, tracking: 0.1em, "08 · DETAILED REPORT  ·  02 " + inc.occ_date + "  ·  03 " + inc.disc_date),
          text(font: font-mono, size: 4.5pt, fill: c-gold, weight: "bold", inc.country)
        )
        #v(3.5pt)
        #dropcap-para(inc.description, cap-col: c-teal, sz: 7.85pt, leading-val: 0.49em)
        #v(5pt)
        #grid(
          columns: (1fr, 1fr),
          gutter: 10pt,
          text(font: font-sans, size: 5.8pt, fill: c-charcoal)[#text(font: font-mono, size: 4.6pt, weight: "bold", fill: c-gold, "07 ACTORS ") #inc.actors],
          text(font: font-sans, size: 5.8pt, fill: c-charcoal)[#text(font: font-mono, size: 4.6pt, weight: "bold", fill: c-teal, "09 SYSTEM ") #inc.ai_system],
        )
      ]
      v(7.5pt)
      grid(
        columns: (1fr, 1fr, 1fr),
        gutter: 6.5pt,
        tint-card("14 · Response", inc.response, bg: c-low-bg, accent: c-low, bd: c-low-bd, sz: 7.0pt, pad-y: 7pt),
        tint-card("15 · Regulation", inc.regulatory, bg: c-warm-bg, accent: rgb("#5C4B8A"), bd: c-warm-bd, sz: 7.0pt, pad-y: 7pt),
        tint-card("16 · Status", inc.status, bg: c-slate-bg, accent: c-teal, bd: c-slate-bd, sz: 7.0pt, pad-y: 7pt),
      )
      v(1fr)
      quote-card("“" + inc.lessons + "”", "17 · Lessons Learned & Preventive Recommendations", accent: c-teal, bg: rgb("#F3F2EC"), sz: 8.2pt, pad-y: 7.5pt)
      v(1fr)
      dossier-sources(inc, pad-y: 6.5pt)
    } else if variant == 3 {
      // ═══════════════════════════════════════════════════════════════════
      // ARCHETYPE D — BROADSHEET ASYMMETRIC SPLIT (Full-Page Balance!)
      // ═══════════════════════════════════════════════════════════════════
      grid(
        columns: (1.1fr, 1fr),
        gutter: 10pt,
        align: top,
        [
          #grid(
            columns: (10pt, auto, auto),
            gutter: 5pt,
            align: horizon,
            line(length: 100%, stroke: 1.4pt + c-gold),
            text(font: font-sans, size: 5.2pt, weight: "bold", fill: c-gold, tracking: 0.12em, "DOSSIER · " + inc.id),
            pill(upper(inc.severity), sc.fg, sc.bg, sc.bd, sz: 4.4pt),
          )
          #v(4pt)
          #set par(leading: 0.25em)
          #text(font: font-serif, size: 17.5pt, weight: "bold", fill: c-ink, inc.title)#label(inc.id)
          #v(5pt)
          #line(length: 15mm, stroke: 1.8pt + c-teal)
          #v(5.5pt)
          #set par(leading: 0.52em)
          #text(font: font-mono, size: 5.0pt, fill: c-muted)[
            *02 Occurred:* #inc.occ_date\
            *03 Disclosed:* #inc.disc_date\
            *04 Location:* #inc.location\
            *05 Domain:* #inc.subcategory\
            *Status:* #inc.evidence
          ]
        ],
        [
          #block(width: 100%, fill: c-white, stroke: 0.5pt + c-rule, inset: 2.6pt, radius: 1.5pt)[
            #image(art-path, width: 100%, height: 55mm, fit: "cover")
          ]
          #v(2pt)
          #text(font: font-sans, size: 4.6pt, style: "italic", fill: c-muted, "Archival concept illustration (" + art-cap + ") — Not a photograph. · FIG. " + code-short)
        ]
      )
      v(1fr)
      grid(
        columns: (1.08fr, 1fr),
        gutter: 11pt,
        [
          #dropcap-para(inc.description, cap-col: c-teal, sz: 8.1pt, leading-val: 0.51em)
          #v(6.5pt)
          #text(font: font-mono, size: 4.7pt, weight: "bold", fill: c-gold, "07 · ACTORS  ") #text(font: font-sans, size: 6.0pt, fill: c-charcoal, inc.actors)
          #v(3pt)
          #text(font: font-mono, size: 4.7pt, weight: "bold", fill: c-teal, "09 · AI SYSTEM  ") #text(font: font-sans, size: 6.0pt, fill: c-charcoal, inc.ai_system)
        ],
        [
          #quote-card("“" + inc.lessons + "”", "17 · Key Takeaway & Safeguard", accent: c-gold, bg: rgb("#F6F4EF"), sz: 8.65pt, pad-y: 9.5pt)
          #v(7.5pt)
          #tint-card("10 · Root Cause & Factors", inc.root_cause, bg: c-teal-bg, accent: c-teal, bd: c-teal-bd, sz: 7.35pt, pad-y: 8pt)
        ]
      )
      v(1fr)
      grid(
        columns: (1fr, 1fr),
        gutter: 8pt,
        tint-card("11 · How It Occurred (Vector)", inc.how_occurred, bg: c-slate-bg, accent: c-obsidian, bd: c-slate-bd, sz: 7.45pt, pad-y: 8.5pt),
        tint-card("12 · Impact Assessment", inc.impact, bg: sc.bg, accent: sc.fg, bd: sc.bd, sz: 7.45pt, pad-y: 8.5pt),
      )
      v(7.5pt)
      grid(
        columns: (1fr, 1fr, 1fr),
        gutter: 7pt,
        tint-card("13 · Consequences", inc.consequences, bg: c-gold-bg, accent: c-gold, bd: c-gold-bd, sz: 7.05pt, pad-y: 7.8pt),
        tint-card("14 · Response", inc.response, bg: c-low-bg, accent: c-low, bd: c-low-bd, sz: 7.05pt, pad-y: 7.8pt),
        tint-card("15 · Regulatory", inc.regulatory, bg: c-warm-bg, accent: rgb("#5C4B8A"), bd: c-warm-bd, sz: 7.05pt, pad-y: 7.8pt),
      )
      v(1fr)
      block(width: 100%, fill: c-obsidian, stroke: (left: 2.5pt + c-gold-lt), radius: (right: 2pt), inset: (x: 11pt, y: 9.5pt))[
        #grid(
          columns: (auto, 0.45pt, 1fr, 0.45pt, auto),
          gutter: 10pt,
          align: horizon,
          [ #text(font: font-display, size: 19pt, fill: sc.dark-fg, upper(if inc.severity == "Critical" { "CRIT" } else { inc.severity })) #v(1.5pt) #sev-pips(inc.severity, w: 6pt, ht: 2.3pt, dark: true) ],
          line(angle: 90deg, length: 10mm, stroke: 0.35pt + rgb("#26384E")),
          [
            #text(font: font-mono, size: 4.7pt, weight: "bold", fill: c-teal-lt, tracking: 0.09em, "16 · CURRENT STATUS & SUBSEQUENT DEVELOPMENTS")
            #v(2.5pt)
            #text(font: font-body, size: 7.45pt, fill: rgb("#E5E9F0"), inc.status)
          ],
          line(angle: 90deg, length: 10mm, stroke: 0.35pt + rgb("#26384E")),
          align(center)[
            #text(font: font-display, size: 14.5pt, fill: c-gold-lt, upper(inc.month.slice(0, 3)) + " '26")
            #linebreak()
            #text(font: font-mono, size: 4.2pt, fill: rgb("#CBD5E1"), str(inc.sources.len()) + " SOURCES")
          ]
        )
      ]
      v(1fr)
      dossier-sources(inc, pad-y: 6.5pt)
    } else {
      // ═══════════════════════════════════════════════════════════════════
      // ARCHETYPE E — SPLIT HERO + OBSIDIAN TELEMETRY (Full-Page Balance!)
      // ═══════════════════════════════════════════════════════════════════
      dossier-opener(inc, code-short, sc, ec, kicker-col: c-teal, bar-col: c-teal)
      v(4.5pt)
      dossier-meta-strip(inc, accent: c-teal)
      v(6pt)
      grid(
        columns: (1.72fr, 1fr),
        gutter: 7pt,
        block(width: 100%, fill: c-white, stroke: 0.5pt + c-rule, inset: 2.6pt, radius: 1.5pt)[
          #image(art-path, width: 100%, height: 40mm, fit: "cover")
        ],
        block(
          width: 100%, height: 40mm + 5.2pt, fill: c-obsidian, stroke: (top: 1.8pt + sc.dark-fg), radius: (bottom: 2pt), inset: (x: 10pt, y: 8pt),
        )[
          #grid(columns: (1fr, auto), align: horizon, text(font: font-mono, size: 4.5pt, weight: "bold", fill: c-gold-lt, tracking: 0.1em, "CASE AT A GLANCE"), text(font: font-mono, size: 4.5pt, fill: rgb("#94A3B8"), "#" + code-short + " / " + str(total-num)))
          #v(6pt)
          #grid(columns: (auto, 1fr), gutter: 8pt, align: horizon, text(font: font-display, size: 25pt, top-edge: "cap-height", bottom-edge: "baseline", fill: sc.dark-fg, upper(if inc.severity == "Critical" { "CRIT" } else { inc.severity })), [ #sev-pips(inc.severity, w: 7pt, ht: 2.8pt, dark: true) #v(2.5pt) #text(font: font-mono, size: 4.3pt, fill: rgb("#CBD5E1"), "06 · SEVERITY TIER") ])
          #v(6pt)
          #line(length: 100%, stroke: 0.4pt + rgb("#26384E"))
          #v(5pt)
          #grid(columns: (1fr, 1fr), gutter: 6pt, [ #text(font: font-mono, size: 4.1pt, fill: c-teal-lt, "MONTH") #linebreak() #text(font: font-sans, size: 6.2pt, weight: "bold", fill: c-white, inc.month.slice(0, 3) + " 2026") ], [ #text(font: font-mono, size: 4.1pt, fill: c-gold-lt, "SOURCES") #linebreak() #text(font: font-sans, size: 6.2pt, weight: "bold", fill: c-white, str(inc.sources.len()) + " Cited") ])
        ]
      )
      v(2pt)
      grid(columns: (1fr, auto), text(font: font-sans, size: 4.75pt, style: "italic", fill: c-muted, "Archival concept illustration (" + art-cap + ") — Not a photograph of the incident."), text(font: font-mono, size: 4.5pt, weight: "bold", fill: c-teal, "FIG. " + code-short + " · FIELD DOSSIER"))
      v(1fr)
      block(width: 100%, fill: c-white, stroke: (top: 1.6pt + c-obsidian, left: 0.45pt + c-rule, right: 0.45pt + c-rule, bottom: 0.45pt + c-rule), inset: (x: 10.5pt, y: 8.5pt), breakable: false)[
        #grid(columns: (1fr, auto), align: horizon, text(font: font-sans, size: 5.1pt, weight: "bold", fill: c-teal, tracking: 0.11em, "08 · DETAILED INCIDENT REPORT"), text(font: font-mono, size: 4.8pt, fill: c-gold, weight: "bold", "05 · " + upper(inc.subcategory)))
        #v(4pt)
        #dropcap-para(inc.description, cap-col: c-teal, sz: 8.0pt, leading-val: 0.50em)
        #v(5pt)
        #line(length: 100%, stroke: 0.35pt + c-rule)
        #v(4pt)
        #grid(columns: (1.25fr, 1fr), gutter: 10pt, text(font: font-sans, size: 6.0pt, fill: c-charcoal)[#text(font: font-mono, size: 4.8pt, weight: "bold", fill: c-gold, "07 · ACTORS  ") #inc.actors], text(font: font-sans, size: 6.0pt, fill: c-charcoal)[#text(font: font-mono, size: 4.8pt, weight: "bold", fill: c-teal, "09 · AI SYSTEM  ") #inc.ai_system])
      ]
      v(1fr)
      grid(columns: (1fr, 1fr), column-gutter: 8pt, row-gutter: 7pt,
        tint-card("10 · Root Cause & Factors", inc.root_cause, bg: c-gold-bg, accent: c-gold, bd: c-gold-bd, sz: 7.45pt, pad-y: 8pt),
        tint-card("11 · How It Occurred (Vector)", inc.how_occurred, bg: c-teal-bg, accent: c-teal, bd: c-teal-bd, sz: 7.45pt, pad-y: 8pt),
        tint-card("12 · Impact Assessment", inc.impact, bg: sc.bg, accent: sc.fg, bd: sc.bd, sz: 7.45pt, pad-y: 8pt),
        tint-card("13 · Financial, Legal & Op. Consequences", inc.consequences, bg: c-slate-bg, accent: c-obsidian, bd: c-slate-bd, sz: 7.45pt, pad-y: 8pt),
      )
      v(7pt)
      grid(columns: (1fr, 1fr), gutter: 8pt,
        tint-card("14 · Response & Mitigation", inc.response, bg: c-low-bg, accent: c-low, bd: c-low-bd, sz: 7.4pt, pad-y: 7.5pt),
        tint-card("15 · Regulatory Actions & Litigation", inc.regulatory, bg: c-warm-bg, accent: rgb("#5C4B8A"), bd: c-warm-bd, sz: 7.4pt, pad-y: 7.5pt),
      )
      v(1fr)
      block(width: 100%, fill: c-obsidian, stroke: (left: 2.5pt + c-teal-lt), radius: (right: 2pt), inset: (x: 10.5pt, y: 8.5pt), breakable: false)[
        #grid(columns: (1fr, auto), gutter: 12pt, align: horizon, [
          #text(font: font-mono, size: 4.8pt, weight: "bold", fill: c-teal-lt, tracking: 0.1em, "16 · CURRENT STATUS & SUBSEQUENT DEVELOPMENTS")
          #v(2.5pt)
          #set par(leading: 0.46em)
          #text(font: font-body, size: 7.4pt, fill: rgb("#E5E9F0"), inc.status)
        ], pill(upper(inc.evidence), ec.fg, c-white, ec.bd, sz: 4.45pt, r: 5pt))
      ]
      v(7.5pt)
      quote-card("“" + inc.lessons + "”", "17 · Lessons Learned & Preventive Recommendations", accent: c-teal, bg: rgb("#F3F2EC"), sz: 8.35pt, pad-y: 8pt)
      v(1fr)
      dossier-sources(inc, pad-y: 6.5pt)
    }
  ]
}
