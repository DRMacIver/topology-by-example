---
name: Torsion-free integral homology for countably metacompact pseudonormal T₀ spaces of countable dimension and covering dimension at most one
kind: implication
hypotheses: [t0, countably-metacompact, pseudonormal, countable-dimensional, dim-at-most-one]
conclusion: torsion-free-homology
status: lean
lean: TopologyByExample.DimensionClosedCurves.dimension_torsionFreeHomology
---
## Statement

Every [countably metacompact](../properties/countably-metacompact.md)
[pseudonormal](../properties/pseudonormal.md) [$T_0$](../properties/t0.md) space $X$
of [countable dimension](../properties/countable-dimensional.md)
and [covering dimension at most one](../properties/dim-at-most-one.md)
has [torsion-free integral homology](../properties/torsion-free-homology.md).

## Proof

By the [closed-point construction](t0-countably-metacompact-pseudonormal-countable-dimension-closed-points.md),
$X$ is homotopy equivalent to a Hausdorff space $Y$ of covering
dimension at most one.
The [integral homology of $Y$ is torsion-free](weak-hausdorff-dimension-one-torsion-free-homology.md)
in every degree. Homotopy invariance gives the same conclusion for $X$. $\blacksquare$
