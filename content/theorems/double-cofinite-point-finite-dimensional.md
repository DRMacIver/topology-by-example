---
name: Covering dimension of a double cofinite-point extension
kind: transfer
operator: double-cofinite-point
clauses:
  - [~arg1.t2, result.finite-dimensional]
status: lean
lean: TopologyByExample.CofinitePoint.Double.dimAtMostTwo
lean_proof: "fun h ↦ ⟨2, @TopologyByExample.CofinitePoint.Double.dimAtMostTwo X _ h⟩"
---
## Statement

If $X$ is [Hausdorff](../properties/t2.md), its
[double cofinite-point extension](../operators/double-cofinite-point.md)
has covering dimension at most two. In particular it is
[finite-dimensional](../properties/finite-dimensional.md).

## Proof

Let $p$ and $q$ be the added points. In a finite open cover reserve one
member containing $q$. Without $q$ the space is the
[cofinite-point extension of $X$, of dimension at most one](cofinite-point-dim-at-most-one.md).
Restrict all members of the cover to this subspace and shrink them to an
open cover of multiplicity at most two. The shrunken sets are open in the
whole space, since its complement $\{q\}$ is closed. Restore the reserved
member to its original size. Multiplicity rises by at most one, so it is
at most three. $\blacksquare$
