---
name: 'Selective sequential pseudocompactness implies selective pseudocompactness'
kind: implication
hypotheses: [selectively-sequentially-pseudocompact]
conclusion: selectively-pseudocompact
status: lean
lean: TopologyByExample.SelectivelySequentiallyPseudocompactSpace.selectivelyPseudocompact
---
## Statement

Every [selectively sequentially pseudocompact](../properties/selectively-sequentially-pseudocompact.md)
space is [selectively pseudocompact](../properties/selectively-pseudocompact.md).

## Proof

Choose points from the given open sets with a convergent subsequence.
Its limit is a cluster point of the full sequence of chosen points. $\blacksquare$
