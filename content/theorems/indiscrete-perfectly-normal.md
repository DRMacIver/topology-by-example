---
name: Indiscrete spaces are perfectly normal
kind: general
status: lean
lean: TopologyByExample.IndiscreteTopology.perfectlyNormalSpace
concerns:
  properties: [perfectly-normal]
---
## Statement

Every space $X$ with the indiscrete topology, whose only open sets are
$\emptyset$ and $X$, is [perfectly normal](../properties/perfectly-normal.md).

## Proof

The closed sets of $X$ are $\emptyset$ and $X$. Both are open, so both are $G_\delta$
sets. Of two disjoint closed sets one is empty, so $\emptyset$ and $X$ are
disjoint open sets containing them. $\blacksquare$
