---
name: Anticompactness when all compact sets are countable and no injective sequence converges
kind: implication
hypotheses: [compact-sets-countable, ~has-nontrivial-convergent-sequence]
conclusion: anticompact
status: lean
lean: TopologyByExample.CompactSetsCountable.anticompact_of_no_sequence
---
## Statement

If $X$ has [only countable compact subsets](../properties/compact-sets-countable.md)
and has no [nontrivial convergent sequence](../properties/has-nontrivial-convergent-sequence.md),
then $X$ is [anticompact](../properties/anticompact.md).

## Proof

Suppose $K$ is an infinite compact subspace of $X$. Since $K$ is
countable, it is [sequentially compact](compact-countable-implies-sequentially-compact.md).
It therefore has a [nontrivial convergent sequence](sequentially-compact-infinite-implies-has-nontrivial-convergent-sequence.md).
The inclusion $K\to X$ preserves injectivity and convergence, contradicting
the hypothesis. $\blacksquare$
