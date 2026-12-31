---
name: 'Countably paracompact collectionwise Hausdorff W-spaces that are submetacompact T₀ spaces are pseudonormal'
kind: implication
hypotheses: [w-space, collectionwise-hausdorff, countably-paracompact, t0, submetacompact]
conclusion: pseudonormal
status: lean
lean: TopologyByExample.WSpace.pseudo_of_cp
lean_proof: >-
  @TopologyByExample.WSpace.pseudo_of_cp X t h1 h2
  (@TopologyByExample.CollectionwiseHausdorffSpace.ClosureCriteria.submeta X t h4 h5).pts h3
---
## Statement

Let $X$ be a [countably paracompact](../properties/countably-paracompact.md)
[collectionwise Hausdorff](../properties/collectionwise-hausdorff.md)
[$W$-space](../properties/w-space.md).
If $X$ is [submetacompact](../properties/submetacompact.md) and [$T_0$](../properties/t0.md),
then $X$ is [pseudonormal](../properties/pseudonormal.md).

## Proof

Submetacompactness gives [closed specialisations](t0-submetacompact-nonempty-implies-has-closed-point.md).
Apply the [pseudonormality criterion](w-space-collectionwise-hausdorff-pseudonormal-test.md). $\blacksquare$
