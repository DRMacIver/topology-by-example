---
name: Partition spaces are ultraparacompact
kind: implication
hypotheses: [partition-topology]
conclusion: ultraparacompact
status: lean
lean: TopologyByExample.PartitionTopologySpace.ultraparacompact
cross_ids:
  pi-base: [T000469]
---
## Statement

Every partition space is ultraparacompact.

## Proof

The blocks form a disjoint open cover. Given any open cover, each
block lies in every cover member that meets it, since open sets are
unions of blocks. Thus the blocks refine the cover. $\blacksquare$
