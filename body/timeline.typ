#import "@preview/cetz:0.3.0"

#let _stroke = 1pt
#let _fill = black

#let _entry(
  daterange,
  title,
  position,
  description,
) = {
  block(
    inset: (left: 4pt),
    below: 0pt,
    block(
      stroke: (left: _stroke),
      inset: (left: 8pt, bottom: 8pt, top: 8pt),
      below: 0pt,
      stack(
        {
          set text(fill: gray, size: 12pt)
          daterange
          v(6pt)
        },
        if position != none {
          set text(weight: "light")
          position
          v(6pt)
        },
        {
          set text(weight: "black")
          place(
            horizon,
            dx: -12pt,
            circle(radius: 4pt, stroke: none, fill: _fill)
          )
          title
        },
        if description != none {
          v(12pt)
          description
        },
      )
    )
  )
}

#let _arrow = cetz.canvas({
  import cetz.draw: *
  circle((), radius: 0)
  line(
    (4pt, 0),
    (4pt, -16pt),
    mark: (end: "straight", scale: 1.5)
  )
})

#let timeline(entries) = {
  //for entry in entries.values() {
  //  entry
  //}
  for e in entries.values() {
    _entry(
      box({
        str(e.at("from", default: ""))
        sym.space
        sym.dash
        sym.space
        str(e.at("to", default: ""))
      }),
      e.name,
      e.at("position", default: none),
      e.at("description", default: none)
    )
  }
  _arrow
}