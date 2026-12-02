#import "../Packages/canvas-html.typ": *
#import "@preview/physica:0.9.8" as physica: pdv

#set math.accent(dotless: false)
#let dd = physica.dd.with(d: $d$)
#let dv = physica.dv.with(d: $d$)

#set document(
  title: "Discussion 10 Notes",
  author: "Chen Liang",
  date: datetime(year: 2026, month: 12, day: 1),
)

#show: canvas-html.with(
  course-id: "1103419",
  image-ids: (
    "Critical points on circle.svg" : "32762053",
    "Decomposition.png" : "32762174",
    "Linear function on circle with gradient.svg" : "32762054",
    "Parabola with gradient.svg" : "32762055",
    "Parabola.svg" : "32762056",
    "River string.svg" : "32762058",
    "Trail elevation.svg" : "32762061",
  ),
)

#show columns: it => {
  if target() == "html" {
    return it.body
  } else {
    it
  }
}

#context if target() == "html" {
  outline()
}

#show figure.caption: it => pad(x: 2em, it)

= Warm-Up

#exercise[
  The graph below shows the parabola $y = x^(2) + 4 x + 6$  and the line $y = 2 x$ (in blue).
  Discuss how we can easily find the point on the parabola that is closest to the line.
  #figure(
    image(
      "Parabola.svg",
      width: 30%,
      alt: "A parabola opening upwards to the left of a line with positive slope. Gray lines parallel to the line are drawn equally spaced.",
    ),
    caption: [
      The level curves (shown in gray) of the distance function to the blue line are parallel to the blue line.
    ],
  )
]
#solution[
  At the point on the parabola that is closest to the line, the tangent line to the parabola is parallel to the blue line.
  Thus, we can easily find the point by finding where the slope of the tangent line is $2$, which is the slope of the blue line.
  Solving $2 x + 4 = 2$ gives $x = -1$, and the corresponding point on the parabola is $(-1, 3)$.

  Note that at the point $A = (-1, 3)$, the gradient of the distance function is perpendicular to the parabola.
  In contrast, at the point $B$ in the following figure, the gradient is not perpendicular to the parabola, and if we imagine the gradient as a force vector, it will drag the point $B$ along the parabola to the upper left increasing the distance; or conversely, if we drag the point $B$ is the opposite direction, we will decrease the distance.
  At the point $A$ where the distance is minimized, the gradient must be perpendicular to the parabola.
  #figure(
    image(
      "Parabola with gradient.svg",
      width: 30%,
      alt: "Same parabola and line as the previous image with labeled points A and B on the parabola. Vector at A is perpendicular to the parabola, vector at B is not.",
    ),
    caption: [
      The gradient vectors (in blue) of the distance function is perpendicular to the parabola at the point $A$ where the distance is minimized, but not at the point $B$.
    ],
  )
]

= Lagrange Multipliers

We have seen many examples where we find the extrema of a function under a constraint.
- In Discussion 4, we thought about the question of finding the point on a line that minimizes the total distance to two given points.
  One solution was to think about the force vectors and find where the total force is perpendicular to the line.
  This is the exact same logic as the warm-up exercise.
  The force vectors in the question in Discussion 4 are exactly the negative of the gradient of the distance functions to each of two points.
  To minimize the total distance, we just find where the gradient of the total distance function (which is the sum of the two gradients) is perpendicular to the line.
  #figure(
    image(
      "River string.svg",
      width: 50%,
      alt: "A red dot on the blue line and a white path that coincides with the shortest path. Force vectors are drawn on the bead, two parallel to the white path and one perpendicular to the blue line.",
    ),
    caption: [
      The point on the line that minimizes the total distance to the two given points is where the tangent line to the level curve of the distance function is parallel to the line.
    ],
  )
- In Discussion 7, we analyzed a trail on the contour map of a mountain, and we identified that the trail reaches a peak elevation of right under $200$.
  We did by identifying the point where the trail is tangent to a level curve of the elevation function.
  This is equivalent to finding a point where the gradient of the elevation function is perpendicular to the trail.
  #figure(
    image(
      "Trail elevation.svg",
      width: 40%,
      alt: "A trail plan with three marked points labeled 8am, 12pm, and 6pm.",
    ),
    caption: [
      The trail reaches a peak elevation of right under $200$ at the point where the trail is tangent to a level curve of the elevation function.
    ],
  )
- In Discussion 9 warm-up, we found the point on a circle that minimizes a linear function by calculating the gradient of the function, and find the point on the circle where the gradient vector lies in the line through the point that is perpendicular to the circle.
  #figure(
    image(
      "Linear function on circle with gradient.svg",
      width: 40%,
      alt: "A circle and equally spaced parallel lines. A point on the circle is drawn with a blue vector along the line connecting the point and the center of the circle.",
    ),
    caption: [
      The point on the circle that minimizes the linear function is where the gradient (in blue) of the function is perpendicular to the circle.
    ],
  )

Let us revisit the warm-up exercise in Discussion 9.
The goal is to maximize the function $f(x, y) = 12 x + 5 y$ under the constraint $x^(2) + y^(2) = 1$.
Stripping away the context, we just want to maximize the function $f (x, y)$ under the constraint $g (x, y) = c$, the Lagrange multiplier method tells us to write down the system of equations
$
  cases(nabla f = lambda nabla g \,, g (x\, y) = c\,)
$
and solve for the three numbers $x$, $y$, and $lambda$.
Note that the equation $nabla f = lambda nabla g$ is exactly saying that the gradient of $f$ is perpendicular to the constraint by reframing it as being proportional to the gradient of the constraint when thought of as a level curve.
The first equation is actually two equations, one for the $x$-component and one for the $y$-component of the gradients, so really we have three equations
$
  cases(f_(x)(x\, y) = lambda g_(x)(x\, y)\,, f_(y)(x\, y) = lambda g_(y)(x\, y)\,, g (x\, y) = c .)
$
We have $3$ equations and $3$ unknowns, so we can expect to find some discrete solutions.
For our problem, we have
$
  cases(
    12 = 2 lambda x \,,
    5 = 2 lambda y \,,
    x^(2) + y^(2) = 1.
  )
$
From here, there are many ways to solve the system of equations.
For example, we can solve for $x$ and $y$ in terms of $lambda$ using the first two equations, and then plug them into the third equation to solve for $lambda$.
We can also divide the first equation by the second to eliminate $lambda$ and get a relationship between $x$ and $y$, and then plug that into the third equation to solve for $x$ and $y$.
We will do the latter, and we get $12 \/ 5 = x \/ y$ and so $y = 5 x \/ 12$.
Plugging this into the third equation gives
$
  x^2 + ((5x)/12)^2 = 1
  ==> (12^2 x^2 + 5^2 x^2)/12^2 = 1
  ==> (13^2 x^2)/12^2 = 1
  ==> x = plus.minus 12/13
$
which gives $x = plus.minus 12 \/ 13$.
When $x = 12 \/ 13$, we have $y = 5 \/ 13$ (and $lambda = 13\/2$); and when $x = - 12 \/ 13$, we have $y = - 5 \/ 13$ (and $lambda = - 13\/2$).
Therefore, we have two critical points $(12 \/ 13, 5 \/ 13)$ and $(- 12 \/ 13, - 5 \/ 13)$.
The function values at these two points are
$
  f(12/13, 5/13) = 13 quad "and" quad f(-12/13, -5/13) = - 13,
$
which correspond to the maximum and minimum respectively.
This agrees with the result in the previous discussion.

#exercise[
  Find the minimum and maximum of the function $f (x, y) = x^(2) + 2 y^(2) - x$ on the unit circle $x^(2) + y^(2) = 1$ using the method of Lagrange multipliers:
  + Verify that the system of equations for critical points can be written as
    $
      cases(
        2 x - 1 = 2 lambda x \,,
        (4 - 2 lambda) y = 0 \,,
        x^(2) + y^(2) = 1.
      )
    $
  + The second equation implies that either $4 - 2 lambda = 0$ or $y = 0$.
    Solve for the critical points in each case and plot them on the same unit circle.
  + Compute the function values at the critical points and determine which is the minimum and which is the maximum.
]
#solution[
  + Write the constraint as $g (x, y) = x^(2) + y^(2) = 1$, then we can find the critical points by solving
    $
      cases(f_(x) (x\, y) = lambda g_(x) (x\, y)\,, f_(y) (x\, y) = lambda g_(y) (x\, y)\,, g (x\, y) = 1\,)
    $
    which is
    $
      cases(2 x - 1 = 2 lambda x\,, 4 y = 2 lambda y\,, x^(2) + y^(2) = 1 .)
    $
    The second equation can be rearranged to $4 y - 2 lambda y = 0$ and to $(4 lambda - 2) y = 0$ as desired.
  + We have two cases:
    - If $4 - 2 lambda = 0$, then $lambda = 2$, and plugging this into the first equation gives#h(100%)
      $
        2 x - 1 = 4 x => x = - 1/2.
      $
      Then, the third equation gives
      $
        y = plus.minus frac(sqrt(3), 2).
      $
      Both $(- 1/2, frac(sqrt(3), 2))$ and $(- 1/2, - frac(sqrt(3), 2))$ are critical points.
    - If $y = 0$, then $x = plus.minus 1$ are both solutions (if $x = 1$, we can set $lambda = 1 slash 2$; and if $x = - 1$, we can set $lambda = 3 slash 2$).
      Thus, $(1, 0)$ and $(- 1, 0)$ are both critical points.
    #figure(
      image(
        "Critical points on circle.svg",
        width: 30%,
        alt: "Circle with four red points on it. Two are on the x-axis, and two are in the second and third quadrants that are symmetric about the x-axis.",
      ),
      caption: [
        The critical points of the function $f (x, y) = x^(2) + 2 y^(2) - x$ on the unit circle.
      ],
    )
  + The function values at the critical points are
    $
      f (1, 0) = 0, quad f (- 1, 0) = 2, quad f (- 1/2, frac(sqrt(3), 2)) = f (- 1/2, - frac(sqrt(3), 2)) = 9/4.
    $
    Thus, the minimum is $0$ at $(1, 0)$ and the maximum is $9/4$ at both $(- 1/2, frac(sqrt(3), 2))$ and $(- 1/2, - frac(sqrt(3), 2))$.
]

= Optimization on Closed and Bounded Regions

In general, to find the extrema of a function on a closed and bounded region, we need to analyze the critical points in the interior and those on the boundary separately.
The boundary can often be decomposed again into multiple closed and bounded shapes, and we would need to recursively analyze them until we get down to points.

For example, to find the extrema of a function $f (x, y)$ on the half unit disk $x^(2) + y^(2) <= 1$ and $y >= 0$, we need to decompose it into $5$ pieces:
- The interior of the half unit disk.
- The upper semicircle without the endpoints $(- 1, 0)$ and $(1, 0)$.
- The line segment from $(- 1, 0)$ to $(1, 0)$ but without the end points.
- The point $(- 1, 0)$.
- The point $(1, 0)$.
Then, we can apply different methods to different pieces.
- To find critical point in the interior of the half unit disk, we just need to solve $f_(x) (x, y) = 0$ and $f_(y) (x, y) = 0$ and pick the solutions that are in the interior.
- For the upper semicircle and the line segment, we can use Lagrange multiplier and/or substitution to find the critical points on them like we did in the previous section.
  For the line segment, it is really nice to use substitution $y = 0$, and for the upper semicircle, it is often nice to use Lagrange multiplier to avoid square roots.
- The corner points are critical points automatically, we just need to evaluate $f$ at those points.
After we find all the critical points and evaluate $f$ at those points, we can compare the values to find the minimum and maximum.

#figure(
  image(
    "Decomposition.png",
    width: 90%,
    alt: "Decomposition of a half unit disk into 5 pieces as described in the main text.",
  ),
  caption: [
    The five pieces of the half unit disk labeled by the method we can use to find the critical points.
  ],
)

#tip[
  There is no need to analyze whether the critical points are local minima or maxima or saddle points, because on a closed and bounded region, we can always find the global minimum and maximum by simply comparing the function values at all critical points.
]

#exercise[
  + Find the minimum and maximum of the function $f (x, y) = x^(2) + 2 y^(2) - x$ on the unit disk $x^(2) + y^(2) <= 1$.
    _We can reuse the results from the previous exercise!_
  + To find the minimum and maximum of the function $f (x, y, z) = x^(2) + 2 y^(2) - x + z^(2) - 2 z$ on the solid hemisphere $x^(2) + y^(2) + z^(2) <= 1$ with $z >= 0$, how many pieces do we need to decompose the solid hemisphere into?
    For which pieces can we reuse the results from part 1?
  + Find the minimum and maximum in part 2.
]
#solution[
  + We have already found the critical points of $f (x, y)$ on the boundary in the previous exercise.
    So now, we just need to check the critical points in the interior of the unit disk.
    The critical points in the interior are given by solving $f_(x) (x, y) = 0$ and $f_(y) (x, y) = 0$, which are
    $
      2 x - 1 = 0 quad #text[and] quad 4 y = 0,
    $
    Thus, we have a critical point at $(1/2, 0)$, and the value of $f$ at this point is
    $
      f (1/2, 0) = - 1/4.
    $
    Thus, we have a new minimum.
    The maximum is still $9/4$ at the points $(- 1/2, plus.minus frac(sqrt(3), 2))$, but the minimum is now $- 1/4$ at the point $(1/2, 0)$.
  + We can decompose the solid hemisphere into $4$ pieces:
    - The interior of the solid hemisphere $x^(2) + y^(2) + z^(2) < 1$ and $z > 0$.
    - The upper hemisphere $x^(2) + y^(2) + z^(2) = 1$ with $z > 0$.
    - The interior of the unit disk $x^(2) + y^(2) < 1$ with $z = 0$.
    - The boundary of the unit disk $x^(2) + y^(2) = 1$ with $z = 0$.
    We can reuse the results from part 1 for the last two pieces precisely because of the substitution approach to do optimization.
    Specifically, on the plane $z = 0$, the function $f (x, y, 0) = x^(2) + 2 y^(2) - x$ is exactly the same as the function in part 1.
  + The critical points in the interior of the hemisphere are given by solving $f_(x) (x, y, z) = 0$, $f_(y) (x, y, z) = 0$, and $f_(z) (x, y, z) = 0$, which are
    $
      cases(2 x - 1 = 0\,, 4 y = 0\,, 2 z - 2 = 0 .)
    $
    Therefore, we have $x = 1/2$, $y = 0$, and $z = 1$, but this is not in the interior of the hemisphere because $x^2 + y^2 + z^2 > 1$, so we do not have any critical point in the interior.

    Now, we check the critical points on the upper hemisphere.
    The constraint is $x^(2) + y^(2) + z^(2) = 1$, so $f (x, y, z)$ on the hemisphere is equal to $1 + y^(2) - x - 2 z$ (this is a valid substitution), and we can find the critical points of this function on the upper hemisphere instead.
    We will use Lagrange multiplier method again, so we have
    $
      cases(- 1 = 2 lambda x\,, 2 y = 2 lambda y\,, - 2 = 2 lambda z\,, x^(2) + y^(2) + z^(2) = 1 .)
    $
    The second equation becomes $(2 - 2 lambda) y = 0$, so we either have $lambda = 1$ or $y = 0$.
    - If $lambda = 1$, then the first and third equations yield $x = - 1/2$ and $z = - 1$, but there is no such point on the upper hemisphere (no solution for $y$), so we do not have any critical point from this case.
    - If $y = 0$, then we can find the ratio between the first and third equation to find that
      $
        z/x = 2 => z = 2 x .
      $
      Using the constraint equation, we get
      $
        x^(2) + 4 x^(2) = 1 => x = plus.minus frac(1, sqrt(5)).
      $
      If $x = - frac(1, sqrt(5))$, then $z = - frac(2, sqrt(5))$, which is not on the hemisphere (we need $z >= 0$), so the only critical point we get from this case is $(frac(1, sqrt(5)), 0, frac(2, sqrt(5)))$.
      Evaluating $f$ at this point gives
      $
        f (frac(1, sqrt(5)), 0, frac(2, sqrt(5))) = 1 - frac(1, sqrt(5)) - frac(4, sqrt(5)) = 1 - sqrt(5).
      $
      This is the new minimum (note that $sqrt(5)$ is between $2$ and $3$).
    Therefore, we once again have the same maximum $9/4$ at the points $(- 1/2, plus.minus frac(sqrt(3), 2), 0)$, but we have a new minimum $1 - sqrt(5)$ at the point $(frac(1, sqrt(5)), 0, frac(2, sqrt(5)))$.
]
