#import "./content/experience.typ": content

// Each position: role and dates across the top; company and location beside
// an italic summary; then its achievements.
#let render-experience(l) = {
  v(1.33em)
  block(above: 0pt, below: 0.33em,
    (l.heading-2)(leading: 1.1, weight: 700, smallcaps: true)[#content.title])
  for (index, entry) in content.entries.enumerate() {
    if index > 0 { v(1em) }
    grid(
      columns: (1fr, 2fr),
      // Spacing at the edge of a cell is dropped, so the gaps between rows
      // live here: role → company, then header → achievements.
      row-gutter: (0.33em, 0.5em),
      grid.cell(colspan: 2, block(below: 0.67em,
        (l.text-5)(leading: 1.1)[#entry.role #h(1fr) #entry.start — #entry.end])),
      {
        block(below: 0.33em, (l.text-4)(leading: 1.1)[#entry.company])
        block((l.text-3)[#entry.location])
      },
      block((l.text-3)(style: "italic")[#entry.summary]),
      grid.cell(colspan: 2)[
        #for bullet in entry.bullets {
          block(above: 0.5em, (l.text-3)(tracking: 0.1pt)[#bullet])
        }
      ],
    )
  }
}
