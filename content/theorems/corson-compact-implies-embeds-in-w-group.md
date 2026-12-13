---
name: Corson compact spaces embed in topological $W$-groups
kind: implication
hypotheses:
- corson-compact
conclusion: embeds-in-w-group
status: lean
lean: TopologyByExample.PointGames.corson_group
cross_ids:
  pi-base:
  - T000477
---
## Statement

Corson compact spaces embed in topological $W$-groups.

## Proof

In the additive group of countably supported real functions with the product subspace topology, enumerate the support of each point. In round $n$, require differences less than $1/(n+1)$ on the first $n$ coordinates of the support lists of all earlier points. This tests only finitely many coordinates. If $z$ belongs to all the balls, the sequence converges coordinatewise to $z$ on the union of the supports and to zero elsewhere. That limit has countable support, so the group is proximal. It is therefore a [$W$-space](proximal-implies-w-space.md), and the required embedding is given by Corson compactness. $\blacksquare$
