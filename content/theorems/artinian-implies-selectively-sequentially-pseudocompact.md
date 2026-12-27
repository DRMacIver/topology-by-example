---
name: 'Artinian spaces are selectively sequentially pseudocompact'
kind: implication
hypotheses: [artinian]
conclusion: selectively-sequentially-pseudocompact
status: lean
lean: TopologyByExample.ArtinianSpace.selectivelySequentially
---
## Statement

Every [Artinian](../properties/artinian.md) space is
[selectively sequentially pseudocompact](../properties/selectively-sequentially-pseudocompact.md).

## Proof

Use the [finite dense set](artinian-implies-hereditarily-separable.md)
to [choose points with a constant subsequence](finite-dense-implies-selectively-sequentially-pseudocompact.md). $\blacksquare$
