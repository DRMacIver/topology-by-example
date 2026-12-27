---
name: 'Sequential pseudocompactness of a product'
kind: transfer
operator: product
rule: iff-all
property: sequentially-pseudocompact
conditions: [arg1.nonempty, arg2.nonempty]
forward_lean: TopologyByExample.SequentiallyPseudocompactSpace.prod
status: lean
lean: TopologyByExample.SequentiallyPseudocompactSpace.prod_iff
---
## Statement

If both $X$ and $Y$ are [sequentially pseudocompact](../properties/sequentially-pseudocompact.md),
then $X\times Y$ is sequentially pseudocompact. The converse holds when both factors
are nonempty.

## Proof

*From the factors to the product.* Refine each given nonempty open set to
a nonempty open rectangle. Choose a subsequence along which the second sets
eventually meet every neighbourhood of some $y\in Y$. Choose a further
subsequence with the same property for the first sets and a point $x\in X$.
Along this subsequence each basic neighbourhood of $(x,y)$ eventually meets
the rectangles.

*From the product to the factors.* When the factors are nonempty, both
projections are [continuous surjections](sequentially-pseudocompact-dense-images.md). $\blacksquare$
