// ─────────────────────────────────────────────────────────────────────────
// _cv-style.typ — layout functions for the CV.
//
// Single column, Gill Sans headings, Spectral body, no horizontal rules.
// Structure is carried by whitespace, tracking and alignment only.
//
// Import from the Quarto typst block:
//     #import "_cv-style.typ": *
// then call #cv-setup(), #cv-header(...), #section, #subsection, #item, …
// ─────────────────────────────────────────────────────────────────────────

// — palette ————————————————————————————————————————————————————————————
#let ink   = luma(13%)   // titles, roles, publication titles
#let faint = luma(32%)   // descriptive detail lines
#let muted = luma(42%)   // organisations, dates, metadata, footer

// — typefaces ——————————————————————————————————————————————————————————
// Both must resolve from the Quarto `font-paths:` folder (or be installed).
// Spectral: SIL OFL, https://fonts.google.com/specimen/Spectral
// Substitute "Baskervville" here for the older-looking alternative.
#let head = "Gill Sans"
#let body = "Spectral"

// — page + base text ———————————————————————————————————————————————————
// Call once, before any content.
#let cv-setup(name: "", doc) = {
  set document(title: name + " — CV", author: name)
  set page(
    paper: "a4",
    margin: (x: 2.2cm, top: 1.87cm, bottom: 1.6cm),
    footer: context [
      #set text(font: body, size: 7.5pt, fill: muted)
      #grid(
        columns: (1fr, 1fr, 1fr),
        align(left)[#name],
        align(center)[Curriculum Vitæ],
        align(right)[#counter(page).display("1 / 1", both: true)],
      )
    ],
  )
  set text(font: body, size: 9pt, fill: ink, lang: "sv")
  set par(justify: false, leading: 0.62em)
  doc
}

// — header —————————————————————————————————————————————————————————————
// Name in tracked Gill Sans caps, then one quiet run of contact detail.
// `meta` is a list of strings, joined with middots and wrapped freely.
#let cv-header(name, meta) = {
  block(below: 0pt, text(font: head, size: 28pt, weight: "regular",
                         tracking: 0.15em, fill: ink)[#upper(name)])
  block(above: 17pt, below: 0pt, {
    set par(leading: 0.84em)
    text(size: 9.3pt, fill: muted)[
      #meta.join([#h(0.5em) · #h(0.5em)])
    ]
  })
  v(0pt)   // header flows into the first section head on normal section spacing
}

// — section / subsection heads —————————————————————————————————————————
// No rules. `sticky` keeps a head with the entry that follows it.
#let section(title) = block(
  above: 14pt, below: 12pt, sticky: true,
  text(font: head, size: 14pt, weight: "regular", tracking: 0.17em,
       fill: ink)[#upper(title)],
)

#let subsection(title) = block(
  above: 13pt, below: 8pt, sticky: true,
  text(font: head, size: 10pt, weight: "regular", tracking: 0.1em,
       fill: muted)[#upper(title)],
)

// — entry ——————————————————————————————————————————————————————————————
// Role and organisation flush left, dates and place flush right.
// Pass "" for any field that does not apply; it is dropped, not left blank.
#let item(role, org, place, dates, details) = block(
  above: 12pt, below: 0pt, breakable: false,
  {
    set block(spacing: 7.2pt)   // 0.8pt in the handoff collided role/org lines
    grid(columns: (1fr, auto), column-gutter: 0.6cm,
      text(size: 10pt, weight: "bold", fill: ink)[#role],
      text(size: 8.6pt, style: "italic", fill: muted)[#dates])
    if org != "" or place != "" {
      grid(columns: (1fr, auto), column-gutter: 0.6cm,
        text(size: 9pt, fill: muted)[#org],
        text(size: 8.6pt, style: "italic", fill: muted)[#place])
    }
    if details != "" {
      block(text(size: 9pt, fill: faint)[#details])
    }
  },
)

// — two-column key/value block (languages, and the like) ——————————————
#let pairs(rows) = block(above: 9pt, below: 0pt, grid(
  columns: (3cm, 1fr), row-gutter: 6pt,
  ..rows.map(r => (text(weight: "bold")[#r.at(0)],
                   text(fill: faint)[#r.at(1)])).flatten(),
))

// — run-in paragraphs (skills) ————————————————————————————————————————
#let runin(label, text-body) = block(above: 8pt, below: 0pt, [
  #text(weight: "bold")[#label] #text(fill: faint)[#text-body]
])

// — publication lists ——————————————————————————————————————————————————
// Shared numbered gutter. Number is muted so titles lead the column.
#let numbered(n, entry) = block(above: 11pt, below: 0pt, breakable: false, {
  set par(leading: 0.62em)
  grid(columns: (1.75em, 1fr), column-gutter: 0.6em,
    align(right, text(size: 9.3pt, fill: muted)[#n.]),
    entry)
})

// Journal article: title, then one muted reference line.
#let pub(n, year, authors, title, journal) = numbered(n, {
  block(spacing: 5.5pt, text(size: 9.3pt, fill: ink)[#title])
  block(spacing: 0pt, text(size: 8.3pt, fill: muted)[
    #authors. #if journal != "" [#emph[#journal], ]#year.
  ])
})

// Conference abstract: reference line names the congress instead.
#let pubabs(n, authors, title, congress) = numbered(n, {
  block(spacing: 5.5pt, text(size: 9.3pt, fill: ink)[#title])
  block(spacing: 0pt, text(size: 8.3pt, fill: muted)[
    #authors.#if congress != "" [ #emph[#congress].]
  ])
})

// Italic note under a section head, used for the list totals.
#let listnote(content) = block(above: 8pt, below: 13pt,
  text(size: 8.5pt, style: "italic", fill: muted)[#content])
