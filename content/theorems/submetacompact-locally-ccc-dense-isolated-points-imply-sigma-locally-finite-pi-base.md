---
name: 'A σ-locally finite $\pi$-base of isolated singletons under submetacompactness'
kind: implication
hypotheses: [submetacompact, locally-ccc, dense-isolated-points]
conclusion: sigma-locally-finite-pi-base
status: lean
lean: TopologyByExample.DenseIsolatedPoints.sigmaLocallyFinitePiBase_of_submetacompact
---
## Statement

A [submetacompact](../properties/submetacompact.md),
[locally ccc](../properties/locally-ccc.md) space with
[dense isolated points](../properties/dense-isolated-points.md) has
a [σ-locally finite $\pi$-base](../properties/sigma-locally-finite-pi-base.md).

## Proof

Write $D$ for the isolated points. In a neighbourhood satisfying the
[countable chain condition](../properties/countable-chain-condition.md),
the singletons of points in $D$ lying in the neighbourhood form a
pairwise disjoint family of nonempty relatively open sets. Hence the
neighbourhood meets $D$ in only countably many points.

The [singleton decomposition](submetacompact-locally-countable-singletons.md)
now makes $\{\{d\}:d\in D\}$ σ-locally finite. Every nonempty open
set contains one of these open singletons by density, so they form
a $\pi$-base. $\blacksquare$
