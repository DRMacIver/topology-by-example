---
name: 'Size of an open subset'
order: 8
status: lean
lean: TopologyByExample.JonesGraph.Example.open_card
---
## Statement

Every nonempty open subset of $X$ has cardinality $\mathfrak c$.

## Proof

Write the open subset as $X\cap U$ with $U$ open in the plane.
Inside $U$ take a closed horizontal segment of positive length
at height $y$. Its projection is an uncountable closed set and so
its [trace](../../bernstein-colors/results/trace.md) on the
[Bernstein set](levels.md) $L_y$ has size $\mathfrak c$.
Projection is injective on $X$, giving the matching upper bound. $\blacksquare$
