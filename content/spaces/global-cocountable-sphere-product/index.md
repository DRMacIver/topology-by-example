---
name: Global cocountable coarsening of the product of the circle and three-sphere
construction:
  operator: global-cocountable-coarsening
  args: [circle-cross-three-sphere]
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: "TopologyByExample.CocountableOpens (Circle × TopologyByExample.ThreeSphere)"
  module: TopologyByExample.Spaces.CocountableCircleSphere
forms:
  subject: the global cocountable coarsening of the product of the circle and three-sphere
---
## Definition

On [the product of the circle and three-sphere](../circle-cross-three-sphere/index.md)
take the [global cocountable coarsening](../../operators/global-cocountable-coarsening.md).
The open sets are the empty set and the usual open sets with
countable complement.

## Description

Every nonempty open set supports
[transitive motion by homeomorphisms](strongly-locally-homogeneous.md).
The space is [strongly zero-dimensional](strongly-zero-dimensional.md).
It has [infinite fundamental group](finite-fundamental-group.md)
and [nontrivial higher homotopy](aspherical.md).
