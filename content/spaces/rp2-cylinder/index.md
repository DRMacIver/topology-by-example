---
name: Cylinder on the real projective plane
construction:
  operator: product
  args: [real-projective-plane, unit-interval]
lean:
  type: "TopologyByExample.RealProjectivePlane × unitInterval"
  module: TopologyByExample.Spaces.CWCylinderExamples
forms:
  subject: the cylinder on the real projective plane
---
## Definition

Take the product of the [real projective plane](../real-projective-plane/index.md)
with the [closed unit interval](../unit-interval/index.md).

## Description

Sliding the interval coordinate to zero gives a deformation retraction
onto the base. The points at the two ends of the cylinder can be missed
by arbitrarily small perturbations of the identity. This distinguishes
them from interior points, so the cylinder is [not homogeneous](homogeneous.md).
