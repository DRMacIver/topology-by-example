---
name: Finite fundamental groups from trivial first homology for countably metacompact pseudonormal T₀ spaces of countable dimension and covering dimension at most one
kind: implication
hypotheses: [t0, countably-metacompact, pseudonormal, countable-dimensional, dim-at-most-one, trivial-first-homology]
conclusion: finite-fundamental-group
status: lean
lean: TopologyByExample.DimensionClosedCurves.dimension_finite_of_trivial
---
## Statement

Every [countably metacompact](../properties/countably-metacompact.md)
[pseudonormal](../properties/pseudonormal.md) [$T_0$](../properties/t0.md) space $X$
of [countable dimension](../properties/countable-dimensional.md)
and [covering dimension at most one](../properties/dim-at-most-one.md)
with [trivial first homology](../properties/trivial-first-homology.md)
has [finite fundamental groups](../properties/finite-fundamental-group.md).

## Proof

By the [closed-point construction](t0-countably-metacompact-pseudonormal-countable-dimension-closed-points.md),
$X$ is homotopy equivalent to a Hausdorff space $Y$ of covering
dimension at most one.
By homotopy invariance $H_1(Y;\mathbb Z)=0$. Hence
[every fundamental group of $Y$ is finite](weak-hausdorff-dimension-one-trivial-first-finite-pi.md).
The homotopy equivalence identifies each fundamental group of $X$
with one of these groups. $\blacksquare$
