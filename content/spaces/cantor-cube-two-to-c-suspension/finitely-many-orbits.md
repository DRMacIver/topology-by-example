---
value: true
status: lean
lean: TopologyByExample.CantorFan.few
lean_proof: >-
  TopologyByExample.CantorFan.few (Set ℝ) true
---
The defining map from the product is a quotient map by compactness
and [Hausdorff separation](t2.md). Homeomorphisms of $B$ and
homeomorphisms of the interval preserving the set of collapsed
levels therefore act on the image. Indeed the product map and
its inverse respect all identifications.

Given two points at the same height, flip the bits on which their
representatives differ. For $0<t<1$ the positive power map
$u\mapsto u^{\log_{1/2}t}$ carries $1/2$ to $t$ while fixing both
endpoints. Thus one point at each of the heights $0,1/2,1$ suffices
to meet every orbit. $\blacksquare$
