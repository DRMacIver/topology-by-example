---
name: Isolating a point in a discrete join
kind: general
concerns:
  properties: [discrete]
status: lean
lean: TopologyByExample.Watson.pair_nhds
---
## Statement

Suppose two topologies on $X$ together generate the
[discrete topology](../properties/discrete.md). For each $x\in X$
there are neighbourhoods $U,V$ of $x$, one in each topology,
with $U\cap V=\{x\}$.

## Proof

A basic open neighbourhood of $x$ inside $\{x\}$ is a finite
intersection of open sets from the two topologies. Group them
by topology, using $X$ for an empty group. $\blacksquare$
