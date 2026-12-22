---
name: 'Partition topology'
aliases: []
role: secondary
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

Partition topologies interpolate between [discrete](discrete.md) and [indiscrete](indiscrete.md) spaces: they are precisely the topologies induced by equivalence relations, where the open sets are arbitrary unions of equivalence classes. Every partition space is [normal](normal.md) and [completely regular](completely-regular.md), and a partition space is [T₁](t1.md) if and only if it is discrete. They provide simple, transparent test cases for unbundled separation axioms and covering properties.
