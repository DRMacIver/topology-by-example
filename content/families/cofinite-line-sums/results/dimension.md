---
name: Covering dimension of the double extension
order: 2
status: lean
lean: TopologyByExample.CofiniteLineSums.dimension
---
## Statement

A sum of infinitely many lines with two cofinite points has covering dimension two.

## Proof

*Upper bound.* The lines form a Hausdorff space, so the [general bound for double extensions](../../../theorems/double-cofinite-point-finite-dimensional.md) applies.

*Lower bound.* Fix an ordinary point $z$. Cover $Y$ by the complements of $\{q,z\},\{p,z\},\{p,q\}$. In any open shrinking that still covers $Y$, the first member must contain $p$, the second $q$ and the third $z$. The first two members are cofinite. The third contains an open interval on the line through $z$ and therefore meets the intersection of the first two. Thus multiplicity three is unavoidable. $\blacksquare$
