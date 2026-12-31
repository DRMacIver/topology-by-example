---
name: 'Rothberger spaces without injective convergent sequences are anticompact'
kind: implication
hypotheses: [rothberger, ~has-nontrivial-convergent-sequence]
conclusion: anticompact
status: lean
lean: TopologyByExample.CoverGames.rothberger_anticompact
---
## Statement

A [Rothberger space](../properties/rothberger.md) with
[no nontrivial convergent sequence](../properties/has-nontrivial-convergent-sequence.md)
is [anticompact](../properties/anticompact.md).

## Proof

Every compact subset is countably compact, hence
[finite](rothberger-no-sequence-countably-compact-sets.md).
For the [converse](anticompact-implies-no-injective-convergent-sequence.md),
no covering hypothesis is needed. $\blacksquare$
