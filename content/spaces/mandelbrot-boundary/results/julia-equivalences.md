---
name: 'Homotopy equivalences to quadratic Julia sets'
status: lean
lean: TopologyByExample.MandelbrotBoundary.isHomeomorph_to_juliaSet
order: 31
---
## Statement

For any $c\in\mathbb C$, every homotopy equivalence from $B$ to $J_c$
is a homeomorphism.

## Proof

The source and target are metric spaces of dimension at most one
by the dimension bounds for [the boundary](../dim-at-most-one.md)
and [Julia sets](../../../families/quadratic-julia-sets/values/dim-at-most-one.md).
Both spaces are nonempty. A homotopy equivalence restricts to a
[homeomorphism on the points with small circles](../../../theorems/small-circles-homotopy-equivalences.md).
This is [every point](small-circles.md) of $B$, so there is at least
one such point of $J_c$. The [Julia set dichotomy](../../../families/quadratic-julia-sets/results/small-circle-dichotomy.md)
now gives all of $J_c$. $\blacksquare$
