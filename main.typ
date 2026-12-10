#import "@local/press:0.1.0": document

#import "./formatter.typ": make
#import "./masthead.typ": render-masthead
#import "./summary.typ": render-summary
#import "./experience.typ": render-experience
#import "./education.typ": render-education
#import "./clearance.typ": render-clearance

#set std.document(title: "Gregory_Laurent")

#document(
  formatter: make,
  config: (
    theme: (bg: white),
    fonts: (body: "Cascade EB Garamond", heading: "Cascade EB Garamond"),
    base: 11.5pt,
    leading: (min: 1.1, max: 1.3),
    scale: "golden-ditonic",
    page: (paper: "us-letter", margin: 0.75in),
  ),
  compose: l => {
    render-masthead(l)
    render-summary(l)
    v(1.33em)
    render-experience(l)
    v(1.33em)
    grid(
      columns: (3fr, 2fr),
      gutter: 1.5em,
      render-education(l), render-clearance(l),
    )
  },
)
