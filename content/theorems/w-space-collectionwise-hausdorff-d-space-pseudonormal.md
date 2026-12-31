---
name: 'Countably paracompact collectionwise Hausdorff W-spaces that are D-spaces in the sense of van Douwen are pseudonormal'
kind: implication
hypotheses: [w-space, collectionwise-hausdorff, countably-paracompact, van-douwen-d-space]
conclusion: pseudonormal
status: lean
lean: TopologyByExample.WSpace.pseudo_of_cp
lean_proof: >-
  @TopologyByExample.WSpace.pseudo_of_cp X t h1 h2
  (TopologyByExample.CollectionwiseHausdorffSpace.ClosureCriteria.dSpace h4).pts h3
---
## Statement

Let $X$ be a [countably paracompact](../properties/countably-paracompact.md)
[collectionwise Hausdorff](../properties/collectionwise-hausdorff.md)
[$W$-space](../properties/w-space.md).
If $X$ is a [D-space in the sense of van Douwen](../properties/van-douwen-d-space.md),
then $X$ is [pseudonormal](../properties/pseudonormal.md).

## Proof

The D-space property gives a [closed specialisation of each point](paracompact-collectionwise-hausdorff-van-douwen-d-space-implies-normal.md).
Apply the [pseudonormality criterion](w-space-collectionwise-hausdorff-pseudonormal-test.md). $\blacksquare$
