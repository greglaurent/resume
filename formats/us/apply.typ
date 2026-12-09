#import "@local/press:0.1.0": document
#import "formatter.typ": make

#import "masthead.typ": render-masthead
#import "summary.typ": render-summary
#import "experience.typ": render-experience
#import "education.typ": render-education
#import "clearance.typ": render-clearance

#let apply() = document(
  formatter: make,
  config: (
    theme: (bg: white),
    measure: 66,
    base: 11.5pt,
    fonts: (body: "Cascade EB Garamond", heading: "Cascade EB Garamond"),
    scale: "golden-ditonic",
    page: (paper: "us-letter", margin: 0.75in),
  ),
  compose: l => {
    render-masthead(l)
    render-summary(l)
    render-experience(l)

    v(l.gap.section)
    grid(
      columns: (3fr, 2fr),
      gutter: 1.5em,
      render-education(l), render-clearance(l),
    )
  },
)
