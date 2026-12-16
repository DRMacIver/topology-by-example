---
name: Compact partition spaces have finitely many open sets
kind: implication
hypotheses: [compact, partition-topology]
conclusion: finitely-many-open-sets
status: lean
lean: TopologyByExample.PartitionTopologySpace.finite_opens
cross_ids:
  pi-base: [T000658]
---
## Statement

Every compact partition space has only finitely many open sets.

## Proof

The blocks form a disjoint open cover. A finite subcover must contain
every block, so there are only finitely many blocks. Each open set is
a union of blocks, giving only finitely many possibilities. $\blacksquare$
