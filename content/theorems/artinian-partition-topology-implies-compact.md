---
name: Artinian partition spaces are compact
kind: implication
hypotheses: [artinian, partition-topology]
conclusion: compact
status: lean
lean: TopologyByExample.PartitionTopologySpace.compact_of_artinian
cross_ids:
  pi-base: [T000830]
---
## Statement

Every Artinian partition space is compact.

## Proof

In a partition space, complementation reverses the inclusion order
on open sets. Thus the descending chain condition on open sets
implies the ascending chain condition. The space is therefore
Noetherian and in particular compact. $\blacksquare$
