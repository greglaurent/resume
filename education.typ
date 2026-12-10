#import "./content/education.typ": content

// Each school with its year, then the degree and major.
#let render-education(l) = {
  v(1.33em)
  block(above: 0pt, below: 0.33em, (l.heading-2)(leading: 1.1, weight: 700)[#content.title])
  for entry in content.entries {
    block(below: 0.33em, (l.heading-3)(leading: 1.1, weight: 700)[#entry.school #sym.bullet #entry.year])
    block(below: 0.33em, (l.text-4)(leading: 1.1)[#entry.degree])
    block((l.text-3)[#entry.major])
  }
}
