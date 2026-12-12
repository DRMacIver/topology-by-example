---
name: Sequentially compact anticompact spaces are finite
kind: implication
hypotheses: [anticompact, sequentially-compact]
conclusion: finite
status: lean
lean: TopologyByExample.finite_of_anticompactSpace_of_seqCompactSpace
---
## Statement

Every [sequentially compact](../properties/sequentially-compact.md) [anticompact](../properties/anticompact.md) space is finite.

## Proof

An infinite space contains an injective sequence. Sequential compactness gives a convergent subsequence, contradicting [anticompactness](anticompact-implies-no-injective-convergent-sequence.md). $\blacksquare$
