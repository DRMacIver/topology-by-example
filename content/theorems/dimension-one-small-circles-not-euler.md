---
name: "Small circles obstruct vanishing Euler characteristic"
kind: general
concerns: {properties: [dim-at-most-one, euler-characteristic-zero, normal, t2], spaces: [circle]}
status: lean
lean: TopologyByExample.PolishSpaces.not_euler_of_small_circles
---
## Statement

Let $X$ be a nonempty normal Hausdorff space of covering dimension at
most one. If every nonempty open subset contains a circle then $X$
does not have [vanishing Euler characteristic](../properties/euler-characteristic-zero.md).

## Proof

Its [first homology over the rationals](dimension-one-small-circles-first-homology.md)
is infinite-dimensional. This violates the finiteness requirement in the definition. $\blacksquare$
