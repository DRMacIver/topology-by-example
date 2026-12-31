---
name: Compact neighbourhoods in Hurewicz collectionwise Hausdorff D-spaces with a countable π-base
kind: implication
hypotheses: [collectionwise-hausdorff, countable-pi-weight, hurewicz, second-category, van-douwen-d-space]
conclusion: ~nowhere-locally-compact
status: lean
lean: TopologyByExample.SelectionPrinciples.Hurewicz.somewhere_pi_dSpace
---
## Statement

Let $X$ be a [collectionwise Hausdorff](../properties/collectionwise-hausdorff.md)
[D-space](../properties/van-douwen-d-space.md) with a
[countable π-base](../properties/countable-pi-weight.md).
If $X$ is [Hurewicz](../properties/hurewicz.md) and of the
[second category](../properties/second-category.md), some point has a
[compact neighbourhood](../properties/nowhere-locally-compact.md).

## Proof

Taking $Y=X$ and a countable π-base in the
[finite selection theorem](hurewicz-finite-dense-region.md) gives
a nonempty open set $W$ such that each open cover has a finite
subfamily whose union has closure containing $\overline W$.
The [compactness criterion for collectionwise Hausdorff D-spaces](collectionwise-d-compact-finite-closures.md)
shows that $\overline W$ is compact. $\blacksquare$
