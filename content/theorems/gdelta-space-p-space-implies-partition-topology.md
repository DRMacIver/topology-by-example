---
name: Every $G_\delta$ P-space has a partition topology
kind: implication
hypotheses:
- gdelta-space
- p-space
conclusion: partition-topology
status: lean
lean: TopologyByExample.GDeltaSpace.partition
cross_ids:
  pi-base:
  - T000515
---
## Statement

Every $G_\delta$ P-space has a partition topology.

## Proof

Every closed set is $G_\delta$ and therefore open. Taking complements, each open set is closed. $\blacksquare$
