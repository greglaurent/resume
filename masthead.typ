#import "@preview/fontawesome:0.5.0": fa-envelope, fa-location-dot, fa-mobile-screen-button
#import "./content/masthead.typ": content

// The variants of each contact detail this resume shows.
#let data = (
  name: content.name.first-initial-last,
  subtitle: content.subtitle,
  phone: content.phone.mobile-us,
  email: content.email.personal,
  location: content.location.city-state,
)

#let icon(glyph) = glyph(font: "Font Awesome 7 Free Solid", solid: true)

// Name in small caps, the subtitle, then phone, location and email spread
// across one line, closed by a rule.
#let render-masthead(l) = {
  block(below: 0pt, (l.heading-1)(leading: 1.1, smallcaps: true)[#data.name])
  block(below: 0.33em, (l.text-4)(leading: 1.1)[#data.subtitle])
  block((l.text-3)[
    #icon(fa-mobile-screen-button) #h(0.4em) #data.phone
    #h(1fr)
    #icon(fa-location-dot) #h(0.4em) #data.location
    #h(1fr)
    #text(baseline: 0.15em, icon(fa-envelope)) #h(0.4em) #data.email
  ])
  block(above: 0.67em, below: 0.67em,
    line(length: 100%, stroke: 0.5pt + rgb("#C4BDB0")))
}
