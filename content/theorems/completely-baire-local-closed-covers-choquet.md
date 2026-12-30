---
name: 'Local countable closed covers by strongly Choquet spaces'
kind: general
concerns:
  properties: [strongly-choquet, completely-baire]
status: lean
lean: TopologyByExample.BranchHedgehog.Choquet.closed_cover
---
## Statement

Let $X$ be [completely Baire](../properties/completely-baire.md).
Suppose each point has a neighbourhood covered by countably many
closed subsets of $X$ which are
[strongly Choquet](../properties/strongly-choquet.md)
as subspaces. Then $X$ is strongly Choquet.

## Proof

Fix a nonempty closed subset $A$ and a point of $A$.
Take such a countable family at that point. The traces
of its members on $A$ are closed in $A$ and their union has
nonempty interior in $A$. Since $A$ is Baire, one trace must
have nonempty interior in $A$. This puts a nonempty relatively
open part of $A$ inside a strongly Choquet subspace, so the
[gluing theorem](strong-choquet-gluing.md) applies. $\blacksquare$
