---
name: Cylinder on the real projective three-space
construction:
  operator: product
  args: [real-projective-three-space, unit-interval]
lean:
  type: "TopologyByExample.RealProjectiveThreeSpace × unitInterval"
  module: TopologyByExample.Spaces.CWCylinderExamples
forms:
  subject: the cylinder on the real projective three-space
---
## Definition

Take the product of the [real projective three-space](../real-projective-three-space/index.md)
with the [closed unit interval](../unit-interval/index.md).

## Description

Sliding the interval coordinate to zero gives a deformation retraction
onto the base. The points at the two ends of the cylinder can be missed
by arbitrarily small perturbations of the identity. This distinguishes
them from interior points, so the cylinder is [not homogeneous](homogeneous.md).
