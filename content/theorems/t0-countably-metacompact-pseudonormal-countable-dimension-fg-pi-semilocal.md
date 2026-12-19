---
name: Semilocal simple connectivity from finite generation of the fundamental group for path-connected countably metacompact pseudonormal T₀ spaces of countable dimension and covering dimension at most one
kind: implication
hypotheses: [t0, countably-metacompact, pseudonormal, countable-dimensional, dim-at-most-one, path-connected, finitely-generated-fundamental-group]
conclusion: semilocally-simply-connected
status: lean
lean: TopologyByExample.DimensionClosedCurves.dimension_semiSimple_of_fg_pi
---
## Statement

Every [path-connected](../properties/path-connected.md)
[countably metacompact](../properties/countably-metacompact.md)
[pseudonormal](../properties/pseudonormal.md) [$T_0$](../properties/t0.md) space $X$
of [countable dimension](../properties/countable-dimensional.md)
and [covering dimension at most one](../properties/dim-at-most-one.md)
with a [finitely generated fundamental group](../properties/finitely-generated-fundamental-group.md)
is [semilocally simply connected](../properties/semilocally-simply-connected.md).

## Proof

For the empty space the conclusion is vacuous. Otherwise path
connectedness identifies $H_1(X;\mathbb Z)$ with the abelianisation
of the fundamental group. The images of a finite generating set
generate this abelianisation, so the
[first homology criterion](t0-countably-metacompact-pseudonormal-countable-dimension-first-homology-semilocal.md)
applies over $\mathbb Z$. $\blacksquare$
