---
name: 'Countable compact subsets in weakly first countable weakly σ-discrete weakly locally compact $T_1$ spaces'
kind: implication
hypotheses: [weakly-first-countable, weakly-sigma-discrete, t1, weakly-locally-compact]
conclusion: compact-sets-countable
status: lean
lean: TopologyByExample.RadialMore.Weak.compact_layers_of_local
---
## Statement

A [weakly first countable](../properties/weakly-first-countable.md),
[weakly σ-discrete](../properties/weakly-sigma-discrete.md),
[weakly locally compact](../properties/weakly-locally-compact.md)
[$T_1$](../properties/t1.md) space has
[only countable compact subsets](../properties/compact-sets-countable.md).

## Proof

Use [induction on the discrete layers](weakly-sigma-discrete-countable-traces.md)
with the family of all compact subsets. Given a closed $S$, suppose
its nonisolated points meet every compact set in a countable set.

For a compact $K$, cover it by the interiors of finitely many compact
neighbourhoods. The union $U$ of these interiors meets the nonisolated
points of $S$ in a countable set. Each open cover of $U$ has a finite
subfamily covering $K$, so the [countable trace lemma](weak-base-countable-trace.md)
gives countability of $S\cap K$, as required. $\blacksquare$
