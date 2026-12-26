---
name: 'A cofinite layer precludes the almost P property'
kind: transfer
operator: cofinite-layer
clauses:
  - [~result.almost-p-space]
status: lean
lean: TopologyByExample.CofiniteLayer.not_almostP
---
## Statement

The [cofinite layer extension](../operators/cofinite-layer.md)
fails to be an [almost P-space](../properties/almost-p-space.md).

## Proof

Choose a countably infinite proper subset $A$ of the new layer.
Since every new singleton is closed, the complement of $A$ is a
nonempty $G_\delta$ set. It has empty interior because every
nonempty open set contains all but finitely many points of $A$. $\blacksquare$
