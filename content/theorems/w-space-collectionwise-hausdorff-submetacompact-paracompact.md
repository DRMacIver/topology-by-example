---
name: 'Almost Lindelöf collectionwise Hausdorff W-spaces that are submetacompact T₀ spaces are paracompact'
kind: implication
hypotheses: [w-space, collectionwise-hausdorff, almost-lindelof, t0, submetacompact]
conclusion: paracompact
status: lean
lean: TopologyByExample.WSpace.para_of_almost
lean_proof: >-
  @TopologyByExample.WSpace.para_of_almost X t h1 h2
  (@TopologyByExample.CollectionwiseHausdorffSpace.ClosureCriteria.submeta X t h4 h5).pts h3
---
## Statement

Let $X$ be an [almost Lindelöf](../properties/almost-lindelof.md)
[collectionwise Hausdorff](../properties/collectionwise-hausdorff.md)
[$W$-space](../properties/w-space.md).
If $X$ is [submetacompact](../properties/submetacompact.md) and [$T_0$](../properties/t0.md),
then $X$ is [paracompact](../properties/paracompact.md).

## Proof

Submetacompactness gives [closed specialisations](t0-submetacompact-nonempty-implies-has-closed-point.md).
Apply the [paracompactness criterion](w-space-collectionwise-hausdorff-paracompact-test.md). $\blacksquare$
