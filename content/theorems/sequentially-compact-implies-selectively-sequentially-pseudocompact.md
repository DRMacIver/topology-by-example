---
name: 'Sequential compactness supplies convergent selections'
kind: implication
hypotheses: [sequentially-compact]
conclusion: selectively-sequentially-pseudocompact
status: lean
lean: TopologyByExample.SelectivelySequentiallyPseudocompactSpace.of_seqCompact
---
## Statement

Every [sequentially compact](../properties/sequentially-compact.md) space
is [selectively sequentially pseudocompact](../properties/selectively-sequentially-pseudocompact.md).

## Proof

Choose points arbitrarily from the given nonempty open sets. The resulting
sequence has a convergent subsequence by sequential compactness. $\blacksquare$
