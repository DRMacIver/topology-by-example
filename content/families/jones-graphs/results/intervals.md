---
name: 'Connectedness over an interval'
order: 14
status: lean
lean: TopologyByExample.JonesGraph.Example.interval
references:
  - source: baron-2017-big-graphs
    locator: 'item 5(iii), p. 61'
    note: 'Connectedness for the whole graph.'
---
## Statement

The part of $X$ above any nonempty open interval $I$ of first
coordinates is connected. The interval can be unbounded or all of
$\mathbb R$.

## Proof

Suppose two open sets $U,V$ in the strip $I\times\mathbb R$ induce
a separation of the graph there. They are disjoint by
[density](dense.md). Their projections are nonempty open subsets of
$I$ covering $I$, so the projections overlap by connectedness.
Choose a nondegenerate closed interval $J$ in the overlap.

For every $x\in J$, the vertical over $x$ meets both $U$ and $V$.
Being connected, it contains a point outside their union.
Hence $(J\times\mathbb R)\setminus(U\cup V)$ is closed in the plane
with first projection $J$. This contradicts the intersection condition
as the two opens already cover the graph over $J$. $\blacksquare$
