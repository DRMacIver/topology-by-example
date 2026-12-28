---
name: Scattered spaces without nontrivial convergent sequences are anticompact
kind: implication
hypotheses: [scattered, ~has-nontrivial-convergent-sequence]
conclusion: anticompact
status: lean
lean: TopologyByExample.anticompact_of_scattered_of_no_sequence
---
## Statement

Every [scattered](../properties/scattered.md) space without a
[nontrivial convergent sequence](../properties/has-nontrivial-convergent-sequence.md)
is [anticompact](../properties/anticompact.md).

## Proof

Otherwise there is an [infinite compact sequentially discrete
subspace](compact-sequentially-discrete-subspace.md). It inherits
scatteredness, so it is
[anticompact](sequentially-discrete-scattered-implies-anticompact.md).
Being compact, it must be finite, a contradiction. $\blacksquare$
