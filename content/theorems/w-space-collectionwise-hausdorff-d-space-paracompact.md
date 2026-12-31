---
name: 'Almost Lindelöf collectionwise Hausdorff W-spaces that are D-spaces in the sense of van Douwen are paracompact'
kind: implication
hypotheses: [w-space, collectionwise-hausdorff, almost-lindelof, van-douwen-d-space]
conclusion: paracompact
status: lean
lean: TopologyByExample.WSpace.para_of_almost
lean_proof: >-
  @TopologyByExample.WSpace.para_of_almost X t h1 h2
  (TopologyByExample.CollectionwiseHausdorffSpace.ClosureCriteria.dSpace h4).pts h3
---
## Statement

Let $X$ be an [almost Lindelöf](../properties/almost-lindelof.md)
[collectionwise Hausdorff](../properties/collectionwise-hausdorff.md)
[$W$-space](../properties/w-space.md).
If $X$ is a [D-space in the sense of van Douwen](../properties/van-douwen-d-space.md),
then $X$ is [paracompact](../properties/paracompact.md).

## Proof

The D-space property gives a [closed specialisation of each point](paracompact-collectionwise-hausdorff-van-douwen-d-space-implies-normal.md).
Apply the [paracompactness criterion](w-space-collectionwise-hausdorff-paracompact-test.md). $\blacksquare$
