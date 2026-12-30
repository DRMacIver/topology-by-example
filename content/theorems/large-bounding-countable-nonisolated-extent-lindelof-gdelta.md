---
name: 'When $\mathfrak b>\aleph_1$, countable extent and countably many nonisolated points give a Lindelöf $G_\delta$ modification'
kind: general
concerns:
  properties: [countable-extent, lindelof-gdelta-modification]
axioms: [~bounding-number-aleph-one]
status: lean
lean: TopologyByExample.NodecMartin.of_few
---
## Statement

Assume [$\mathfrak b>\aleph_1$](../axioms/bounding-number-aleph-one.md).
Every space with [countable extent](../properties/countable-extent.md)
and only countably many nonisolated points has a
[Lindelöf $G_\delta$ modification](../properties/lindelof-gdelta-modification.md).

## Proof

Let $Q$ be the set of nonisolated points. The complement of an open
set containing $Q$ is closed and consists of isolated points, so it is
closed discrete and hence countable.
Apply the [countable core theorem](large-bounding-countable-core-lindelof-gdelta.md). $\blacksquare$
