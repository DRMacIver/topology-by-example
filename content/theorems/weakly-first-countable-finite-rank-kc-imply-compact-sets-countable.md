---
name: 'Countable compact subsets in weakly first countable KC-spaces of finite rank'
kind: implication
hypotheses: [weakly-first-countable, finite-cantor-bendixson-rank, kc-space]
conclusion: compact-sets-countable
status: lean
lean: TopologyByExample.RadialMore.Weak.compact_sets
---
## Statement

In every [weakly first countable](../properties/weakly-first-countable.md)
[KC-space](../properties/kc-space.md) of
[finite Cantor–Bendixson rank](../properties/finite-cantor-bendixson-rank.md),
[all compact subsets are countable](../properties/compact-sets-countable.md).

## Proof

Each singleton is compact and hence closed, so the space is $T_1$.
Fix a compact set $K$, also closed. We show that its intersection with
each derivative is countable, working backwards from the empty derivative.
The derivatives are closed since each step removes relatively isolated
points.

For successive derivatives $S,S'$, the set $K\cap S$ is closed and
compact. Its nonisolated points lie in $K\cap S'$, which is countable
by induction. Apply the [countable trace lemma](weak-base-countable-trace.md)
to $K\cap S$ with $U=X$ and $V=K\cap S$. At the zeroth derivative
this gives countability of $K$. $\blacksquare$
