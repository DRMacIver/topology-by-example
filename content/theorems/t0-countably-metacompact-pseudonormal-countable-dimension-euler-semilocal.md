---
name: Semilocal simple connectivity from Euler characteristic zero for countably metacompact pseudonormal T₀ spaces of countable dimension and covering dimension at most one
kind: implication
hypotheses: [t0, countably-metacompact, pseudonormal, countable-dimensional, dim-at-most-one, euler-characteristic-zero]
conclusion: semilocally-simply-connected
status: lean
lean: TopologyByExample.DimensionClosedCurves.dimension_semiSimple_of_euler
---
## Statement

Every [countably metacompact](../properties/countably-metacompact.md)
[pseudonormal](../properties/pseudonormal.md) [$T_0$](../properties/t0.md) space $X$
of [countable dimension](../properties/countable-dimensional.md)
and [covering dimension at most one](../properties/dim-at-most-one.md)
with [Euler characteristic zero](../properties/euler-characteristic-zero.md)
is [semilocally simply connected](../properties/semilocally-simply-connected.md).

## Proof

The hypothesis on the Euler characteristic includes finite dimensionality
of $H_1(X;\mathbb Q)$. Thus the
[first homology criterion](t0-countably-metacompact-pseudonormal-countable-dimension-first-homology-semilocal.md)
applies with $R=\mathbb Q$. $\blacksquare$
