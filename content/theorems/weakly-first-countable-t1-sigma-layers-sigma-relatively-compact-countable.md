---
name: 'Countability of weakly first countable weakly σ-discrete σ-relatively compact $T_1$ spaces'
kind: implication
hypotheses: [weakly-first-countable, t1, weakly-sigma-discrete, sigma-relatively-compact]
conclusion: countable
status: lean
lean: TopologyByExample.RadialMore.Weak.countable_layers_of_sigma
---
## Statement

A [weakly first countable](../properties/weakly-first-countable.md),
[weakly σ-discrete](../properties/weakly-sigma-discrete.md),
[σ-relatively compact](../properties/sigma-relatively-compact.md)
[$T_1$](../properties/t1.md) space is
[countable](../properties/countable.md).

## Proof

By [induction on the discrete layers](weakly-sigma-discrete-countable-traces.md)
with the single set $X$, it suffices to count a closed $S$ with only
countably many nonisolated points. Write $X=\bigcup_n V_n$, where every
open cover of $X$ has a finite subfamily covering any given $V_n$.
The [countable trace lemma](weak-base-countable-trace.md) with $U=X$
gives countability of $S\cap V_n$ for every $n$, hence of their union $S$. $\blacksquare$
