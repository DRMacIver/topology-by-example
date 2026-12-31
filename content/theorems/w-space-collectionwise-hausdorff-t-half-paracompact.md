---
name: 'Almost Lindelöf collectionwise Hausdorff W-spaces that are T₁⁄₂ spaces are paracompact'
kind: implication
hypotheses: [w-space, collectionwise-hausdorff, almost-lindelof, t-half]
conclusion: paracompact
status: lean
lean: TopologyByExample.WSpace.para_of_almost
lean_proof: >-
  @TopologyByExample.WSpace.para_of_almost X t h1 h2
  (TopologyByExample.THalfSpace.closedPoint h4) h3
---
## Statement

Let $X$ be an [almost Lindelöf](../properties/almost-lindelof.md)
[collectionwise Hausdorff](../properties/collectionwise-hausdorff.md)
[$W$-space](../properties/w-space.md).
If $X$ is [$T_{1/2}$](../properties/t-half.md),
then $X$ is [paracompact](../properties/paracompact.md).

## Proof

Each point [specialises to a closed point](t-half-closed-specialisations.md).
Apply the [paracompactness criterion](w-space-collectionwise-hausdorff-paracompact-test.md). $\blacksquare$
