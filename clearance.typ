#import "./content/clearance.typ": content

// The clearance level with its year, then its status.
#let render-clearance(l) = {
  v(1.33em)
  block(above: 0pt, below: 0.33em, (l.heading-2)(leading: 1.1, weight: 700)[#content.title])
  block(below: 0.33em, (l.heading-3)(leading: 1.1, weight: 700)[#content.level #sym.bullet #content.year])
  block((l.text-4)(leading: 1.1)[#content.status])
}
