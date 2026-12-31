---
name: 'Rothberger $T_1$ spaces without injective convergent sequences are strongly KC'
kind: implication
hypotheses: [t1, rothberger, ~has-nontrivial-convergent-sequence]
conclusion: strongly-kc
status: lean
lean: TopologyByExample.CoverGames.rothberger_stronglyKC
---
## Statement

A [Rothberger](../properties/rothberger.md) [$T_1$](../properties/t1.md)
space with [no nontrivial convergent sequence](../properties/has-nontrivial-convergent-sequence.md)
is [strongly KC](../properties/strongly-kc.md).

## Proof

All countably compact subsets are
[finite](rothberger-no-sequence-countably-compact-sets.md).
Finite subsets of a $T_1$ space are closed. $\blacksquare$
