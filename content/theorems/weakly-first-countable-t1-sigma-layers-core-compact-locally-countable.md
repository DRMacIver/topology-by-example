---
name: 'Local countability from core-compactness and weak first countability in weakly $\sigma$-discrete $T_1$ spaces'
kind: implication
hypotheses: [weakly-first-countable, weakly-sigma-discrete, t1, core-compact]
conclusion: locally-countable
status: lean
lean: TopologyByExample.RadialMore.Weak.locally_countable_layers_of_core
---
## Statement

Every [weakly first countable](../properties/weakly-first-countable.md),
[weakly σ-discrete](../properties/weakly-sigma-discrete.md),
[core-compact](../properties/core-compact.md)
[$T_1$](../properties/t1.md) space $X$ is
[locally countable](../properties/locally-countable.md).

## Proof

Write $V\ll U$ when $V\subseteq U$ and every open cover of $U$ has
a finite subfamily covering $V$. Use
[induction on the discrete layers](weakly-sigma-discrete-countable-traces.md)
with all open sets $V\ll X$. Suppose $S$ is closed and its nonisolated
points meet each such open set in a countable set.

For $V\ll X$, [interpolate](way-below-interpolation.md)
an open $U$ with $V\ll U\ll X$. The nonisolated points of $S$ in
$U$ form a countable set, so the [countable trace lemma](weak-base-countable-trace.md)
gives countability of $S\cap V$. This proves that every open $V\ll X$
is countable. Each point belongs to one by core-compactness. $\blacksquare$
