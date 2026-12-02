#import "@preview/cetz:0.4.2" as cetz
#import "@preview/numty:0.1.0" as nt
#set page(width: auto, height: auto, margin: 0.5pt, fill: white.transparentize(100%))

#cetz.canvas(length: 2cm, {
  import cetz.draw: *

  let axis = line.with(stroke: 1pt + gray.darken(20%), mark: (end: "straight"))

  let x-min = -1.5
  let x-max = 1.5
  let y-min = -1.5
  let y-max = 1.5

  axis((x-min, 0), (x-max, 0))
  content((x-max, 0), anchor: "west", padding: (bottom: 5pt, left: 2pt))[#text(14pt, gray.darken(20%), $x$)]
  axis((0, y-min), (0, y-max))
  content((0, y-max), anchor: "north-west", padding: (left: 4pt))[#text(14pt, gray.darken(20%), $y$)]

  circle((0, 0), radius: 1, stroke: black + 1.5pt)

  let critical-points = (
    (1, 0),
    (- 1, 0),
    (- 1/2, calc.sqrt(3)/2),
    (- 1/2, - calc.sqrt(3) / 2),
  )

  for point in critical-points {
    circle(point, radius: 3pt, fill: red, stroke: none)
  }
})


