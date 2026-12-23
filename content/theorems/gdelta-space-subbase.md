---
name: $G_\delta$ spaces and subbases
kind: general
status: lean
lean: TopologyByExample.GDeltaSpace.of_subbasis
concerns:
  properties: [gdelta-space, second-countable]
---
## Statement

Let $X$ be a [second countable](../properties/second-countable.md) space with a subbase whose members are countable unions of closed sets. Then $X$ is a [$G_\delta$ space](../properties/gdelta-space.md).

## Proof

A finite intersection of countable unions of closed sets is a countable union of closed sets. So the members of the base given by the subbase are such unions. Every open set of the second countable space $X$ is the union of countably many members of this base, and hence it is a countable union of closed sets. So every closed set is a countable intersection of open sets. $\blacksquare$
