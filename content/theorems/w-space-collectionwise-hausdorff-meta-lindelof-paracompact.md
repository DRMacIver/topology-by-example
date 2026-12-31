---
name: 'Almost Lindelöf collectionwise Hausdorff W-spaces that are countably metacompact meta-Lindelöf T₀ spaces are paracompact'
kind: implication
hypotheses: [w-space, collectionwise-hausdorff, almost-lindelof, t0, countably-metacompact, meta-lindelof]
conclusion: paracompact
status: lean
lean: TopologyByExample.WSpace.para_of_almost
lean_proof: >-
  @TopologyByExample.WSpace.para_of_almost X t h1 h2
  (@TopologyByExample.CollectionwiseHausdorffSpace.ClosureCriteria.metaLindelof X t h4 h5 h6).pts h3
---
## Statement

Let $X$ be an [almost Lindelöf](../properties/almost-lindelof.md)
[collectionwise Hausdorff](../properties/collectionwise-hausdorff.md)
[$W$-space](../properties/w-space.md).
If $X$ is [$T_0$](../properties/t0.md), is
[countably metacompact](../properties/countably-metacompact.md) and is
[meta-Lindelöf](../properties/meta-lindelof.md),
then $X$ is [paracompact](../properties/paracompact.md).

## Proof

These two refinement properties give
[closed specialisations](t0-meta-lindelof-countably-metacompact-nonempty-implies-has-closed-point.md).
Apply the [paracompactness criterion](w-space-collectionwise-hausdorff-paracompact-test.md). $\blacksquare$
