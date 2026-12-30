---
name: 'Countable extent and countably many nonisolated points suffice for a Lindelöf Gδ modification'
kind: general
concerns:
  properties: [countable-extent, lindelof-gdelta-modification]
axioms: [~bounding-number-aleph-one]
status: lean
lean: TopologyByExample.NodecMartin.of_few
---
## Statement

Assume $\mathfrak b>\aleph_1$. A space of countable extent
with only countably many nonisolated points has a Lindelöf
$G_\delta$ modification.

## Proof

Take $Q$ to be the nonisolated points. The complement of each
open superset of $Q$ is closed discrete and hence countable.
Apply the [countable core theorem](large-bounding-countable-core-lindelof-gdelta.md). $\blacksquare$
