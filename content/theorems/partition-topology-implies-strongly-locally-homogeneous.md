---
name: Partition spaces are strongly locally homogeneous
kind: implication
hypotheses: [partition-topology]
conclusion: strongly-locally-homogeneous
status: lean
lean: TopologyByExample.PartitionTopologySpace.stronglyLocal
---
## Statement

Every space with a [partition topology](../properties/partition-topology.md)
is [strongly locally homogeneous](../properties/strongly-locally-homogeneous.md).

## Proof

The blocks are a base of open sets. Interchanging any two points of a block
and fixing all other points preserves each open set, since open sets are unions of
blocks. These transpositions are homeomorphisms supported in the chosen block. $\blacksquare$
