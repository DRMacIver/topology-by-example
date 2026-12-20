---
name: Semilocal simple connectivity from finitely generated homology for countably metacompact pseudonormal T₀ spaces of countable dimension and covering dimension at most one
kind: implication
hypotheses: [t0, countably-metacompact, pseudonormal, countable-dimensional, dim-at-most-one, finitely-generated-homology]
conclusion: semilocally-simply-connected
status: lean
lean: TopologyByExample.DimensionClosedCurves.dimension_semiSimple_of_fg_homology
---
## Statement

Every [countably metacompact](../properties/countably-metacompact.md)
[pseudonormal](../properties/pseudonormal.md) [$T_0$](../properties/t0.md) space $X$
of [countable dimension](../properties/countable-dimensional.md)
and [covering dimension at most one](../properties/dim-at-most-one.md)
with [finitely generated homology](../properties/finitely-generated-homology.md)
is [semilocally simply connected](../properties/semilocally-simply-connected.md).

## Proof

In particular $H_1(X;\mathbb Z)$ is finitely generated. Apply the
[first homology criterion](t0-countably-metacompact-pseudonormal-countable-dimension-first-homology-semilocal.md)
with $R=\mathbb Z$. $\blacksquare$
