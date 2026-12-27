---
name: 'Small projections on both sides of the graph'
order: 10
status: lean
lean: TopologyByExample.JonesGraph.Example.small_projection
---
## Statement

If $C$ is an analytic subset of the plane contained in $X$ or in
$\mathbb R^2\setminus X$, then $\pi[C]$ is countable.

## Proof

For $C$ disjoint from $X$, use the
[analytic intersection condition](analytic.md).
For $C\subseteq X$, an uncountable projection would give a
[compact subset with uncountable projection](compact-witness.md),
contrary to [countability of compact subsets](compact.md). $\blacksquare$
