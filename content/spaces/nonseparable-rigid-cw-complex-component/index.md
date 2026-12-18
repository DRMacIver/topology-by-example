---
name: Component of the nonseparable rigid CW complex
aliases: []
construction: base
conditions:
- condition: nonempty
  status: lean
  lean: instance
  lean_proof: "TopologyByExample.RigidCW.Data.component_nontrivial TopologyByExample.NonseparableRigidCW.cellData TopologyByExample.NonseparableRigidCW.root |>.to_nonempty"
- condition: nontrivial
  status: lean
  lean: instance
  lean_proof: "TopologyByExample.RigidCW.Data.component_nontrivial TopologyByExample.NonseparableRigidCW.cellData TopologyByExample.NonseparableRigidCW.root"
lean:
  type: TopologyByExample.NonseparableRigidCW.RootComponent
  module: TopologyByExample.Spaces.NonseparableRigidCW
forms:
  subject: the component of the nonseparable rigid CW complex
---
## Definition

The connected component of a vertex in the
[nonseparable rigid CW complex](../nonseparable-rigid-cw-complex/index.md).

## Description

The component is clopen in the complex, so it is itself a [CW complex](cw-complex.md) and is
[rigid](rigid.md). It is [injectively path connected](injectively-path-connected.md) and
[locally injectively path connected](locally-injectively-path-connected.md), but it is not
[first countable](first-countable.md), not [separable](separable.md) and has
[more than $2^{\mathfrak c}$ points](cardinality-at-most-2-to-c.md).
