---
name: Connected, totally disconnected spaces are discrete
kind: implication
hypotheses: [connected, totally-disconnected]
conclusion: discrete
cross_ids:
  pi-base: [T000108, T000864]
status: lean
lean: TopologyByExample.discreteTopology_of_preconnectedSpace
---
## Statement

Every [connected](../properties/connected.md),
[totally disconnected](../properties/totally-disconnected.md) space is
[discrete](../properties/discrete.md).

## Proof

Let $X$ be connected and totally disconnected. Then $X$ itself is a connected
subset of $X$, so it has at most one point. Every subset of a space with at most
one point is $\emptyset$ or the whole space, so it is open. $\blacksquare$

So a connected, totally disconnected space has at most one point.
