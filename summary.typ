#import "./content/summary.typ": content

// The summary paragraph, closed by a rule.
#let render-summary(l) = {
  block(above: 0.33em, below: 0.33em, (l.text-3)[#content])
  block(above: 0.67em, below: 0pt,
    line(length: 100%, stroke: 0.5pt + rgb("#C4BDB0")))
}
