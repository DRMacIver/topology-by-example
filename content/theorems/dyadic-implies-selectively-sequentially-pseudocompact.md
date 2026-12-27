---
name: 'Convergent selections in dyadic spaces'
kind: implication
hypotheses: [dyadic]
conclusion: selectively-sequentially-pseudocompact
status: lean
lean: TopologyByExample.SelectivelySequentiallyPseudocompactSpace.of_dyadic
---
## Statement

Every [dyadic](../properties/dyadic.md) space is
[selectively sequentially pseudocompact](../properties/selectively-sequentially-pseudocompact.md).

## Proof

The empty space satisfies the condition vacuously. The two-point discrete
space is sequentially compact, hence [admits convergent selections](sequentially-compact-implies-selectively-sequentially-pseudocompact.md).
So do its [arbitrary powers](selectively-sequentially-pseudocompact-products.md)
and their [continuous images](selectively-sequentially-pseudocompact-dense-images.md). $\blacksquare$
