---
name: 'A $G_\delta$ diagonal and the absence of nontrivial convergent sequences'
kind: implication
hypotheses: [gdelta-diagonal, ~has-nontrivial-convergent-sequence]
conclusion: anticompact
status: lean
lean: TopologyByExample.anticompact_of_diagonal_of_no_sequence
---
## Statement

A space with a [$G_\delta$ diagonal](../properties/gdelta-diagonal.md)
and no [nontrivial convergent sequence](../properties/has-nontrivial-convergent-sequence.md)
is [anticompact](../properties/anticompact.md).

## Proof

Each compact subspace is
[sequentially compact](compact-subspace-diagonal-sequences.md).
An infinite one would contain a sequence of distinct points, and any
convergent subsequence would contradict the hypothesis. $\blacksquare$
