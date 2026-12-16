---
name: Cylinder on the product of the circle and the real projective plane
construction:
  operator: product
  args: [circle-cross-real-projective-plane, unit-interval]
lean:
  type: "(Circle × TopologyByExample.RealProjectivePlane) × unitInterval"
  module: TopologyByExample.Spaces.CWComplexes.Bundle07
forms:
  subject: the cylinder on the product of the circle and the real projective plane
---
## Definition

Take the product of the [product of the circle and the real projective plane](../circle-cross-real-projective-plane/index.md)
with the [closed unit interval](../unit-interval/index.md).

## Description

Sliding the interval coordinate to zero gives a deformation retraction
onto the base. The points at the two ends of the cylinder can be missed
by arbitrarily small perturbations of the identity. This distinguishes
them from interior points, so the cylinder is [not homogeneous](homogeneous.md).
