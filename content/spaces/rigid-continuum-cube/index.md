---
name: Rigid continuum cube
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.Spaces.RigidContinuumCube.Space
  module: TopologyByExample.Spaces.GroupsAndActions.Bundle06
forms:
  subject: the rigid continuum cube
---
## Definition

The space obtained by applying the rigid dendrite attachment construction along a countable dense sequence in the product of the [continuum cube](../continuum-cube/index.md) $I^I$ with the [unit interval](../unit-interval/index.md) $I$.

## Description

Crossing the continuum cube with $I$ removes all cut points while preserving compactness, separability, and connectedness, so the rigid dendrite attachment along a countable dense sequence produces a [rigid](rigid.md), [compact](compact.md), [Hausdorff](t2.md) space. Because it retracts continuously onto the continuum cube, it is [not sequentially compact](sequentially-compact.md) and hence not metrizable.
