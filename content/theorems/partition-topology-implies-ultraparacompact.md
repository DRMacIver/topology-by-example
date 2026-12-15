---
name: 'Partition spaces are ultraparacompact'
kind: implication
hypotheses: [partition-topology]
conclusion: ultraparacompact
status: lean
lean: TopologyByExample.PartitionTopologySpace.ultraparacompact
---
## Statement

Every [partition space](../properties/partition-topology.md)
is [ultraparacompact](../properties/ultraparacompact.md).

## Proof

The blocks of the partition are open and disjoint, and every open
set is a union of blocks. Thus the blocks refine every open cover. $\blacksquare$
