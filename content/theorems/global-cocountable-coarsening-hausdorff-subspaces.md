---
name: Hausdorff subspaces when all nonempty opens are cocountable
kind: general
concerns:
  properties: [countable, t2]
status: lean
lean: TopologyByExample.CocountableOpens.countable_of_embedding
---
## Statement

On a space $X$ keep just the empty set and the original open
sets with countable complement. Every [Hausdorff](../properties/t2.md)
space embedding in this coarsening is [countable](../properties/countable.md).

## Proof

Consider a subspace with two distinct points. If it is Hausdorff
they have disjoint nonempty relatively open neighbourhoods. Each
has countable complement in the subspace. The two complements
cover it, so it is countable. A subspace with fewer than two
points is countable as well. $\blacksquare$
