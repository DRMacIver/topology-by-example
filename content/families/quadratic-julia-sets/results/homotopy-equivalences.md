---
name: 'When a homotopy equivalence is a homeomorphism'
status: lean
lean: TopologyByExample.isHomeomorph_of_not_semiSimple_juliaSet
order: 29
---
## Statement

If $J_c$ fails to be semilocally simply connected, every homotopy
equivalence $J_c\to J_d$ to another quadratic Julia set is a
homeomorphism.

## Proof

Some point of $J_c$ has a circle in every neighbourhood, by the
[circle-free neighbourhood criterion](../../../theorems/no-circle-nearby-semilocally-simple.md).
By the [small circle dichotomy](small-circle-dichotomy.md) this holds
at every point. Both Julia sets are metrizable and of
[dimension at most one](../values/dim-at-most-one.md).
The equivalence therefore [restricts to a homeomorphism](../../../theorems/small-circles-homotopy-equivalences.md)
of the points with arbitrarily small circles. In particular there is
at least one such point in $J_d$, so the dichotomy gives all of $J_d$
as well. $\blacksquare$
