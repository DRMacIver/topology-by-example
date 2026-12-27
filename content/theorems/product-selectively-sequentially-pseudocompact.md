---
name: 'Selective sequential pseudocompactness of a product'
kind: transfer
operator: product
rule: iff-all
property: selectively-sequentially-pseudocompact
conditions: [arg1.nonempty, arg2.nonempty]
forward_lean: TopologyByExample.SelectivelySequentiallyPseudocompactSpace.prod
status: lean
lean: TopologyByExample.SelectivelySequentiallyPseudocompactSpace.prod_iff
---
## Statement

If both $X$ and $Y$ are [selectively sequentially pseudocompact](../properties/selectively-sequentially-pseudocompact.md),
then $X\times Y$ is selectively sequentially pseudocompact. The converse holds when both factors
are nonempty.

## Proof

*From the factors to the product.* Refine the given nonempty open sets to
nonempty open rectangles. Choose points in the second coordinates with a
convergent subsequence. Along its indices choose first coordinates having
a further convergent subsequence. Fill in the remaining choices arbitrarily.
The selected pairs converge on the final subsequence.

*From the product to the factors.* When the factors are nonempty, both
projections are [continuous surjections](selectively-sequentially-pseudocompact-dense-images.md). $\blacksquare$
