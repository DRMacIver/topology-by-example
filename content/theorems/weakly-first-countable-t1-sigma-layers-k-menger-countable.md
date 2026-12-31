---
name: 'Weak first countability and $k$-Menger selections in weakly $\sigma$-discrete spaces'
kind: implication
hypotheses: [weakly-first-countable, t1, weakly-sigma-discrete, k-menger]
conclusion: countable
status: lean
lean: TopologyByExample.RadialMore.Weak.countable_layers_of_k_menger
---
## Statement

A [weakly first countable](../properties/weakly-first-countable.md),
[weakly σ-discrete](../properties/weakly-sigma-discrete.md)
[$T_1$](../properties/t1.md) space with the
[$k$-Menger property](../properties/k-menger.md) is
[countable](../properties/countable.md).

## Proof

By [induction on the discrete layers](weakly-sigma-discrete-countable-traces.md)
with the single set $X$, it suffices to count a closed $S$ with
only countably many nonisolated points. For any compact $K$ the
[countable trace lemma](weak-base-countable-trace.md), with $U=X$
and $V=K$, counts $S\cap K$. The
[$k$-Menger criterion](weak-base-k-menger-countable-traces.md)
now counts $S$. $\blacksquare$
