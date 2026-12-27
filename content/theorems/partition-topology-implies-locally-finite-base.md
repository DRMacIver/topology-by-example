---
name: 'Partition blocks form a locally finite base'
kind: implication
hypotheses: [partition-topology]
conclusion: locally-finite-base
status: lean
lean: TopologyByExample.HasLocallyFiniteBase.of_partition
---
## Statement

A [partition topology](../properties/partition-topology.md) has
a [locally finite base](../properties/locally-finite-base.md).

## Proof

Use the partition blocks themselves. The block through a point
is an open neighbourhood meeting no other block. $\blacksquare$
