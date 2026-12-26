---
name: "Countably many separating coordinates for a Lindelöf space"
kind: general
concerns:
  properties: [lindelof, gdelta-diagonal]
status: lean
lean: TopologyByExample.separating_coordinates
---
## Statement

Suppose the topology of a [Lindelöf](../properties/lindelof.md) space
$X$ is induced by a map $f$ into a product. If $X$ has a
[$G_\delta$ diagonal](../properties/gdelta-diagonal.md), a countable
set of coordinates of $f$ separates its points.

## Proof

Write the diagonal as $\bigcap_n U_n$ with each $U_n$ open in $X^2$.
For each $n$ cover $X$ by inverse images of basic cylinders $B$
such that $f^{-1}(B)^2\subseteq U_n$. This is possible by taking
open rectangles around diagonal points and refining the intersection
of their two sides. Take a countable subcover for each $n$ and collect
the finitely many coordinates defining each chosen cylinder. Two
points agreeing on all these coordinates belong to exactly the same
members of each subcover. Their pair therefore belongs to every
$U_n$, so the points coincide. $\blacksquare$
