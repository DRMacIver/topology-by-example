---
name: 'Countably paracompact collectionwise Hausdorff W-spaces that are T₁⁄₂ spaces are pseudonormal'
kind: implication
hypotheses: [w-space, collectionwise-hausdorff, countably-paracompact, t-half]
conclusion: pseudonormal
status: lean
lean: TopologyByExample.WSpace.pseudo_of_cp
lean_proof: >-
  @TopologyByExample.WSpace.pseudo_of_cp X t h1 h2
  (TopologyByExample.THalfSpace.closedPoint h4) h3
---
## Statement

Let $X$ be a [countably paracompact](../properties/countably-paracompact.md)
[collectionwise Hausdorff](../properties/collectionwise-hausdorff.md)
[$W$-space](../properties/w-space.md).
If $X$ is [$T_{1/2}$](../properties/t-half.md),
then $X$ is [pseudonormal](../properties/pseudonormal.md).

## Proof

Each point [specialises to a closed point](t-half-closed-specialisations.md).
Apply the [pseudonormality criterion](w-space-collectionwise-hausdorff-pseudonormal-test.md). $\blacksquare$
