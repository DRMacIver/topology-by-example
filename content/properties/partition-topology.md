---
name: 'Partition topology'
aliases: []
role: secondary
counted: false
cross_ids:
  pi-base: P000185
lean: TopologyByExample.PartitionTopologySpace X
lean_invariant: TopologyByExample.Homeomorph.partitionTopology_iff
forms:
  adjective: 'a partition space'
  predicate: 'is a partition space'
  negation: 'is not a partition space'
  plural: 'are a partition space'
  plural_negation: 'are not a partition space'
---
## Definition

A space has a **partition topology** if every open set is closed.

Equivalently, some base partitions the space. Indeed, if every open
set is closed, arbitrary intersections of opens are closed and hence
open, since every closed set is open by complementation. Intersect
all open neighbourhoods of each point. The result is precisely its
class of topologically indistinguishable points, since complements
of open sets are open. These classes form a partition and a base.
Conversely, if the blocks of a partition form a base, the complement
of an open set is a union of blocks, hence open.

## Motivation

A partition topology is given by an equivalence relation, whose classes are the minimal nonempty open sets. The [discrete](../theorems/discrete-implies-partition-topology.md) and the [indiscrete](../theorems/indiscrete-implies-partition-topology.md) topologies are the two extreme cases. The separation properties that do not require points to be distinguished all hold, since every such space is [pseudometrizable](../theorems/partition-topology-implies-pseudometrizable.md). These are exactly the [Alexandrov R₀ spaces](../theorems/alexandrov-r0-implies-partition-topology.md).
