---
name: Indiscrete spaces are connected
kind: general
status: lean
lean: TopologyByExample.IndiscreteTopology.preconnectedSpace
---
## Statement

A space $X$ with the indiscrete topology, whose only open sets are $\emptyset$
and $X$, is not the union of two disjoint nonempty open sets.

## Proof

Suppose that $X = U \cup V$ with $U$ and $V$ disjoint nonempty open sets. The
only nonempty open set is $X$, so $U = V = X$, and then $U \cap V = X$ is
nonempty, contradicting disjointness. $\blacksquare$
