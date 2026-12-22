---
name: Asphericity for countably metacompact pseudonormal T₀ spaces of countable dimension and covering dimension at most one
kind: implication
hypotheses: [t0, countably-metacompact, pseudonormal, countable-dimensional, dim-at-most-one]
conclusion: aspherical
status: lean
lean: TopologyByExample.DimensionClosedCurves.dimension_aspherical
---
## Statement

Every [countably metacompact](../properties/countably-metacompact.md)
[pseudonormal](../properties/pseudonormal.md) [$T_0$](../properties/t0.md) space $X$
of [countable dimension](../properties/countable-dimensional.md)
and [covering dimension at most one](../properties/dim-at-most-one.md)
is [aspherical](../properties/aspherical.md).

## Proof

By the [closed-point construction](t0-countably-metacompact-pseudonormal-countable-dimension-closed-points.md),
$X$ is homotopy equivalent to a Hausdorff space $Y$ of covering
dimension at most one.
The [higher homotopy groups of $Y$ vanish](weak-hausdorff-dimension-one-aspherical.md).
A homotopy equivalence induces isomorphisms on these groups at
each basepoint, so they also vanish for $X$. $\blacksquare$
