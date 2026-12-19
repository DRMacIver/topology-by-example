---
name: Torsion-free fundamental groups for countably metacompact pseudonormal T₀ spaces of countable dimension and covering dimension at most one
kind: implication
hypotheses: [t0, countably-metacompact, pseudonormal, countable-dimensional, dim-at-most-one]
conclusion: torsion-free-fundamental-group
status: lean
lean: TopologyByExample.DimensionClosedCurves.dimension_torsionFree
---
## Statement

Every [countably metacompact](../properties/countably-metacompact.md)
[pseudonormal](../properties/pseudonormal.md) [$T_0$](../properties/t0.md) space $X$
of [countable dimension](../properties/countable-dimensional.md)
and [covering dimension at most one](../properties/dim-at-most-one.md)
has [torsion-free fundamental groups](../properties/torsion-free-fundamental-group.md).

## Proof

By the [closed-point construction](t0-countably-metacompact-pseudonormal-countable-dimension-closed-points.md),
$X$ is homotopy equivalent to a Hausdorff space $Y$ of covering
dimension at most one.
At each $x\in X$ the homotopy equivalence induces an isomorphism from
$\pi_1(X,x)$ to the fundamental group of $Y$ at the image point.
The [fundamental groups of $Y$ are torsion-free](weak-hausdorff-dimension-one-torsion-free.md). $\blacksquare$
