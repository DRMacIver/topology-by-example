---
name: 'Countability of compact subsets'
order: 9
status: lean
lean: TopologyByExample.JonesGraph.Example.compact_countable
---
## Statement

Every compact subset of $X$ is countable.

## Proof

Translate the compact set up by one unit. Its translate is closed in
the plane and misses $X$ since each vertical has only one graph point.
Thus the common first projection of the two sets is countable.
Projection is injective on $X$. $\blacksquare$
