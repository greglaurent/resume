#import "@local/press:0.1.0": cascade-formatter
#import "@local/cascade:0.0.0" as typography

// Document framing is local; Cascade supplies the live typography and components.
#let make(config) = {
  let l = cascade-formatter(typography, config)
  l + (page: body => (l.page)({
    set page(numbering: none)
    body
  }),)
}
