---
name: Countable ordinals with the cocompact topology
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: TopologyByExample.CocompactOrdinal.nonempty}
lean:
  type: TopologyByExample.CocompactOrdinal.Space
  module: TopologyByExample.Spaces.CocompactOrdinal
forms:
  subject: the space of countable ordinals with the cocompact topology
---
## Definition

On the set $[0,\omega_1)$ of [countable ordinals](../omega-one/index.md)
use as nonempty open sets the complements of sets compact in the
ordinary order topology. These form a topology together with the empty
set, since finite unions and nonempty intersections of compact subsets
of a Hausdorff space are compact.

## Description

All bounded initial segments keep their ordinary topology, giving
[unique sequential limits](unique-sequential-limits.md). Every
nonempty open set contains a tail. This lets maps from the
[compact ordinal interval](../omega-one-plus-one/index.md)
detect closedness, giving [compact generation](k2-space.md),
while [compact Hausdorff subspaces cannot do so](k3-space.md).
