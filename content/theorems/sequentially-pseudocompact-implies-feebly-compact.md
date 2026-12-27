---
name: 'Sequential pseudocompactness implies feeble compactness'
kind: implication
hypotheses: [sequentially-pseudocompact]
conclusion: feebly-compact
status: lean
lean: TopologyByExample.SequentiallyPseudocompactSpace.feeblyCompact
---
## Statement

Every [sequentially pseudocompact](../properties/sequentially-pseudocompact.md)
space is [feebly compact](../properties/feebly-compact.md).

## Proof

Choose a subsequence of the given nonempty open sets and a point each of
whose neighbourhoods meets all but finitely many sets of the subsequence.
Every such neighbourhood then meets the original sequence at infinitely
many indices. $\blacksquare$
