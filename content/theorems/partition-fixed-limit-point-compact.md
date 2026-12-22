---
name: Fixed points of homeomorphisms and limit point compactness in partition spaces
kind: implication
hypotheses: [partition-topology, homeomorphism-fixed-point-property]
conclusion: limit-point-compact
status: lean
lean: TopologyByExample.PartitionTopologySpace.limitPointCompact_of_hfpp
---
## Statement

Every [partition space](../properties/partition-topology.md) with the
[homeomorphism fixed-point property](../properties/homeomorphism-fixed-point-property.md)
is [limit point compact](../properties/limit-point-compact.md).

## Proof

There must be exactly one singleton block. Otherwise we can move every
point by permuting the singleton blocks among themselves and permuting
points within each larger block. Indeed, every set of size at least two
admits a permutation without fixed points, a cycle in the finite case
and an interchange of two equipotent halves in the infinite case.

An infinite set therefore contains a point in a nonsingleton block.
Any other point of that block is an accumulation point of the set,
since every neighbourhood contains the whole block. $\blacksquare$
