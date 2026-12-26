---
name: Covering dimension of the double extension
order: 2
status: lean
lean: TopologyByExample.CofiniteLineSums.dimension
---
## Statement

A sum of infinitely many lines with two cofinite points has covering dimension two.

## Proof

*Upper bound.* In a finite open cover reserve one member containing $q$. The remaining space $Y\setminus\{q\}$, with all members of the original cover restricted to it, is the [cofinite-point extension of a Hausdorff space](../../../theorems/cofinite-point-dim-at-most-one.md). Shrink that restricted cover to an open cover of multiplicity at most two. The shrunken sets are open in $Y$, since the subspace is [open](../values/t1.md). Restore the reserved member to its original size. Multiplicity rises by at most one.

*Lower bound.* Fix an ordinary point $z$. Cover $Y$ by the complements of $\{q,z\},\{p,z\},\{p,q\}$. In any open shrinking that still covers $Y$, the first member must contain $p$, the second $q$ and the third $z$. The first two members are cofinite. The third contains an open interval on the line through $z$ and therefore meets the intersection of the first two. Thus multiplicity three is unavoidable. $\blacksquare$
