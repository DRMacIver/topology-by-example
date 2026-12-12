---
name: Anticompact spaces have no nontrivial convergent sequence
kind: implication
hypotheses: [anticompact]
conclusion: ~has-nontrivial-convergent-sequence
status: lean
lean: TopologyByExample.not_hasNontrivialConvergentSequence_of_anticompactSpace
---
## Statement

An [anticompact](../properties/anticompact.md) space admits no [injective convergent sequence](../properties/has-nontrivial-convergent-sequence.md).

## Proof

The range together with the limit is compact. Indeed, one member of any open cover contains the limit and all but finitely many terms. In an anticompact space this makes the range finite. $\blacksquare$
