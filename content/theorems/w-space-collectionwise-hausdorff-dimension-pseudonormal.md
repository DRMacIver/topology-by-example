---
name: 'Countably paracompact collectionwise Hausdorff W-spaces that are T₀ spaces of countable dimension are pseudonormal'
kind: implication
hypotheses: [w-space, collectionwise-hausdorff, countably-paracompact, t0, countable-dimensional]
conclusion: pseudonormal
status: lean
lean: TopologyByExample.WSpace.pseudo_of_cp
lean_proof: >-
  @TopologyByExample.WSpace.pseudo_of_cp X t h1 h2
  (@TopologyByExample.CollectionwiseHausdorffSpace.closed_dimension_points X t h4 inferInstance h5) h3
---
## Statement

Let $X$ be a [countably paracompact](../properties/countably-paracompact.md)
[collectionwise Hausdorff](../properties/collectionwise-hausdorff.md)
[$W$-space](../properties/w-space.md).
If $X$ is [$T_0$](../properties/t0.md) and has
[countable dimension](../properties/countable-dimensional.md),
then $X$ is [pseudonormal](../properties/pseudonormal.md).

## Proof

Countable paracompactness gives
[countable metacompactness](countably-paracompact-implies-countably-metacompact.md).
Countable dimension gives [closed specialisations](t0-countably-metacompact-countable-dimensional-closed-point.md).
Apply the [pseudonormality criterion](w-space-collectionwise-hausdorff-pseudonormal-test.md). $\blacksquare$
