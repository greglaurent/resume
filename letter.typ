#import "./content/masthead.typ": content as sender
#import "./content/letter.typ": content as letter

// An address's location: every part is optional, so a location without
// a part leaves it out.
#let location(of) = (
  street: of.at("street", default: none),
  city-state: of.at("city-state", default: none),
  zip: of.at("zip", default: none),
)

// The variants of each detail this letter shows.
#let data = (
  sender: (
    name: sender.name.first-initial-last,
    location: location(sender.location),
    phone: sender.phone.mobile-us,
    email: sender.email.personal,
  ),
  recipient: (
    name: letter.recipient.name.first-last,
    title: letter.recipient.at("title", default: none),
    department: letter.recipient.at("department", default: none),
    company: letter.recipient.at("company", default: none),
    location: location(letter.recipient.at("location", default: (:))),
  ),
  date: letter.at("date", default: datetime.today().display("[month repr:long] [day padding:none], [year]")),
  salutation: letter.recipient.name.first-last,
  paragraphs: letter.paragraphs,
  greeting: letter.greeting,
  closing: letter.closing,
  enclosure: letter.at("enclosure", default: none),
)

// A block of lines, one per value; a line without a value is left out.
#let lines(..values) = values.pos().filter(line => line != none).join(linebreak())

// Street, then the city and state followed by the zip.
#let address(at) = (
  at.street,
  if at.zip == none { at.city-state } else if at.city-state == none { at.zip } else [#at.city-state #at.zip],
)

// A traditional full-block business letter on its own page, flush left:
// return address, date, inside address, salutation, body, closing, room to
// sign, typed name, enclosure. Cascade's block paragraphs put one blank line
// between the parts. Both addresses are built the same way.
#let render-letter(l) = {
  (l.text-3)(paragraphs: "block")[
    #lines(data.sender.name, ..address(data.sender.location),
      data.sender.phone, data.sender.email)

    #data.date

    #lines(data.recipient.name, data.recipient.title, data.recipient.department,
      data.recipient.company, ..address(data.recipient.location))

    #data.greeting #data.salutation:

    #data.paragraphs.join(parbreak())
    \
     \
    #data.closing, \
    \
     \
    #data.sender.name \
    #if data.enclosure != none [

      #data.enclosure.label: #data.enclosure.item
    ]
  ]
  pagebreak()
}
