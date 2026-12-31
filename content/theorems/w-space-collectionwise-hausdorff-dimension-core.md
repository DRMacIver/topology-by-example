---
name: 'Core-compact collectionwise Hausdorff W-spaces that are countably metacompact T₀ spaces of countable dimension are locally relatively compact'
kind: implication
hypotheses: [w-space, collectionwise-hausdorff, core-compact, t0, countably-metacompact, countable-dimensional]
conclusion: locally-relatively-compact
status: lean
lean: TopologyByExample.WSpace.relative_of_core
lean_proof: >-
  @TopologyByExample.WSpace.relative_of_core X t h1 h2
  (@TopologyByExample.CollectionwiseHausdorffSpace.closed_dimension_points X t h4 h5 h6) h3
---
## Statement

Let $X$ be a [core-compact](../properties/core-compact.md)
[collectionwise Hausdorff](../properties/collectionwise-hausdorff.md)
[$W$-space](../properties/w-space.md).
If $X$ is [$T_0$](../properties/t0.md), is
[countably metacompact](../properties/countably-metacompact.md) and has
[countable dimension](../properties/countable-dimensional.md),
then $X$ is [locally relatively compact](../properties/locally-relatively-compact.md).

## Proof

Countable dimension gives [closed specialisations](t0-countably-metacompact-countable-dimensional-closed-point.md).
Apply the [core-compactness criterion](w-space-collectionwise-hausdorff-core-test.md). $\blacksquare$
