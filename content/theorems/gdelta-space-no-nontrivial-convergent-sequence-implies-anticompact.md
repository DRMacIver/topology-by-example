---
name: '$G_\delta$ spaces without nontrivial convergent sequences are anticompact'
kind: implication
hypotheses: [gdelta-space, ~has-nontrivial-convergent-sequence]
conclusion: anticompact
status: lean
lean: TopologyByExample.anticompact_of_gdelta_of_no_sequence
---
## Statement

A [$G_\delta$ space](../properties/gdelta-space.md) without a
[nontrivial convergent sequence](../properties/has-nontrivial-convergent-sequence.md)
is [anticompact](../properties/anticompact.md).

## Proof

Suppose there is an infinite compact subset. Then there is an
[infinite compact sequentially discrete subspace](compact-sequentially-discrete-subspace.md).
Each of its closed sets is the trace of an ambient closed set, hence
is a $G_\delta$ in the subspace. This makes the subspace
[anticompact](sequentially-discrete-gdelta-space-implies-anticompact.md),
contradicting its compactness and infinitude. $\blacksquare$
