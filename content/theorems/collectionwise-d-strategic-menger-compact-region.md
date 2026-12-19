---
name: A compact neighbourhood from the Menger game in collectionwise Hausdorff D-spaces
kind: implication
hypotheses: [collectionwise-hausdorff, van-douwen-d-space, strategically-menger, second-category]
conclusion: ~nowhere-locally-compact
status: lean
lean: TopologyByExample.CoverGames.not_nowhere_of_cwh_menger
---
## Statement

Let $X$ be a [collectionwise Hausdorff](../properties/collectionwise-hausdorff.md)
[D-space in the sense of van Douwen](../properties/van-douwen-d-space.md).
If $X$ is [strategically Menger](../properties/strategically-menger.md)
and of [second category](../properties/second-category.md), then
$X$ is not [nowhere locally compact](../properties/nowhere-locally-compact.md).

## Proof

The strategy gives a [nonempty open set](second-category-strategic-menger-region.md)
$W$ such that every open cover has a finite subfamily whose union has
closure containing $W$. That closure also contains $\overline W$, so
the [compactness criterion](collectionwise-d-compact-finite-closures.md)
makes $\overline W$ compact. It has nonempty interior. $\blacksquare$
