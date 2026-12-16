---
name: Cylinder on the product of the circle and the real projective three-space
construction:
  operator: product
  args: [circle-cross-rp3, unit-interval]
lean:
  type: "(Circle × TopologyByExample.RealProjectiveThreeSpace) × unitInterval"
  module: TopologyByExample.Spaces.CWComplexes.Bundle07
forms:
  subject: the cylinder on the product of the circle and the real projective three-space
---
## Definition

Take the product of the [product of the circle and the real projective three-space](../circle-cross-rp3/index.md)
with the [closed unit interval](../unit-interval/index.md).

## Description

Sliding the interval coordinate to zero gives a deformation retraction
onto the base. The points at the two ends of the cylinder can be missed
by arbitrarily small perturbations of the identity. This distinguishes
them from interior points, so the cylinder is [not homogeneous](homogeneous.md).
