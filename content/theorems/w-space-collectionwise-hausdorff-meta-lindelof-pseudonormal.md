---
name: 'Countably paracompact collectionwise Hausdorff W-spaces that are meta-Lindelöf T₀ spaces are pseudonormal'
kind: implication
hypotheses: [w-space, collectionwise-hausdorff, countably-paracompact, t0, meta-lindelof]
conclusion: pseudonormal
status: lean
lean: TopologyByExample.WSpace.pseudo_of_cp
lean_proof: >-
  @TopologyByExample.WSpace.pseudo_of_cp X t h1 h2
  (@TopologyByExample.CollectionwiseHausdorffSpace.ClosureCriteria.metaLindelof X t h4 inferInstance h5).pts h3
---
## Statement

Let $X$ be a [countably paracompact](../properties/countably-paracompact.md)
[collectionwise Hausdorff](../properties/collectionwise-hausdorff.md)
[$W$-space](../properties/w-space.md).
If $X$ is [$T_0$](../properties/t0.md) and is
[meta-Lindelöf](../properties/meta-lindelof.md),
then $X$ is [pseudonormal](../properties/pseudonormal.md).

## Proof

Countable paracompactness gives
[countable metacompactness](countably-paracompact-implies-countably-metacompact.md).
These two refinement properties give
[closed specialisations](t0-meta-lindelof-countably-metacompact-nonempty-implies-has-closed-point.md).
Apply the [pseudonormality criterion](w-space-collectionwise-hausdorff-pseudonormal-test.md). $\blacksquare$
