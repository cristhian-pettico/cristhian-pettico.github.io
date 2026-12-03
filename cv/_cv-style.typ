// Look of the PDF CVs. Colors match the website.
#let river = rgb("#1f5f8b")
#let slate = rgb("#586574")
#let rule = rgb("#c5d3de")

#let cvstyle(body) = {
  set page(numbering: none)
  set par(justify: false, leading: 0.55em, spacing: 0.7em)
  set list(indent: 0.2em, body-indent: 0.5em, spacing: 0.45em)
  show link: set text(fill: river)
  show heading: it => block(above: 1.0em, below: 0.55em, width: 100%)[
    #text(size: 10.5pt, weight: "semibold", fill: river)[#it.body]
    #v(-0.6em)
    #line(length: 100%, stroke: 0.6pt + rule)
  ]
  body
}

#let cvheader(name, headline, contacts) = {
  text(size: 21pt, weight: "semibold")[#name]
  v(-0.35em)
  text(size: 11.5pt, fill: slate)[#headline]
  v(0.05em)
  text(size: 8.6pt)[#contacts.join([  |  ])]
}

#let entry(title, org, place, dates) = block(above: 0.75em, below: 0.4em, breakable: false)[
  #grid(columns: (1fr, auto), column-gutter: 1em,
    [*#title*, #org],
    text(fill: slate)[#dates])
  #if place != "" { v(-0.5em); text(size: 8.5pt, fill: slate)[#place] }
]
