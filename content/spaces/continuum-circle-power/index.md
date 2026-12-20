---
name: Continuum power of the circle
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: TopologyByExample.LargeCirclePower.nontrivial}
lean:
  type: "unitInterval → Circle"
  module: TopologyByExample.Spaces.LargeCirclePower
forms:
  subject: the continuum power of the circle
---
## Definition

Take the product of one copy of the [circle](../circle/index.md)
for each point of $[0,1]$.

## Description

This [compact](compact.md), [connected](connected.md)
[topological group](admits-topological-group-structure.md) is
[strongly locally homogeneous](strongly-locally-homogeneous.md)
but [fails countable dense homogeneity](countable-dense-homogeneous.md).
