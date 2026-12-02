#import "@preview/cetz:0.5.3" as cetz
#import "@preview/numty:0.1.0" as nt
#set page(
  width: auto,
  height: auto,
  margin: (top: 0.8pt, left: 0.8pt, right: 0.8pt, bottom: 0.8pt),
  fill: white.transparentize(100%),
)

#set math.accent(dotless: false)

#cetz.canvas(length: 0.8cm, {
  import cetz.draw: *

  let x-min = -5
  let x-max = 5
  let y-min = -2
  let y-max = 10

  let axis = line.with(stroke: 1pt + gray.darken(20%), mark: (end: "straight"))
  axis((x-min, 0), (x-max, 0))
  content((), anchor: "west", padding: (left: 2pt))[#set text(gray.darken(20%)); $x$]
  axis((0, y-min), (0, y-max))
  content((), anchor: "south", padding: (bottom: 2pt))[#set text(gray.darken(20%)); $y$]

  let p(x) = x * x + 4 * x + 6
  let p-prime(x) = 2 * x + 4
  let parabola = nt.linspace(-5, 2, 100).map(x => (x, p(x)))
  parabola = parabola.filter(p => y-min <= p.at(1) and p.at(1) <= y-max)
  on-layer(2, {
    line(..parabola, stroke: red + 2pt)
  })

  let line-slope = 2

  let draw-line(point, slope, ..args) = {
    if float.is-infinite(slope) {
      let x = point.at(0)
      line((x, y-min), (x, y-max), stroke: blue + 1.5pt)
    } else {
      let intercept = point.at(1) - slope * point.at(0)

      let left = x-min
      let right = x-max
      let y-left = slope * left + intercept
      let y-right = slope * right + intercept

      if y-left < y-min {
        left = (y-min - intercept) / slope
        y-left = y-min
      } else if y-left > y-max {
        left = (y-max - intercept) / slope
        y-left = y-max
      }

      if y-right > y-max {
        right = (y-max - intercept) / slope
        y-right = y-max
      } else if y-right < y-min {
        right = (y-min - intercept) / slope
        y-right = y-min
      }

      if nt.all-eq((left, y-left), (right, y-right)) {
        return
      }
      line((left, y-left), (right, y-right), stroke: black + 1pt, ..args)
    }
  }

  let line-sep = 1
  let normal = nt.normalize((-line-slope, 1))
  draw-line((0, 0), line-slope, stroke: blue + 1.5pt)

  let optimal-x = -1
  let optimal-y = p(optimal-x)
  let slope-at-x = p-prime(optimal-x)

  circle((optimal-x, optimal-y), radius: 3pt, fill: red, stroke: none)
  content((), anchor: "west", padding: (left: 4pt))[#set text(red, 18pt); $A$]
  draw-line((optimal-x, optimal-y), slope-at-x, stroke: (dash: "dashed"))

  let gradient = line.with(stroke: blue + 1.5pt, mark: (end: "straight"))

  gradient((optimal-x, optimal-y), (rel: normal))

  let ref-x = -4
  let ref-y = p(ref-x)
  let ref-slope = p-prime(ref-x)

  circle((ref-x, ref-y), radius: 3pt, fill: red, stroke: none)
  content((), anchor: "west", padding: (left: 4pt))[#set text(red, 18pt); $B$]
  gradient((ref-x, ref-y), (rel: normal))
})
