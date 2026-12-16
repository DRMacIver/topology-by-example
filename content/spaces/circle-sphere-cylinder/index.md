---
name: Cylinder on the product of the circle and the sphere
construction:
  operator: product
  args: [circle-cross-sphere, unit-interval]
lean:
  type: "(Circle × TopologyByExample.EuclSphere 2) × unitInterval"
  module: TopologyByExample.Spaces.CWComplexes.Bundle07
forms:
  subject: the cylinder on the product of the circle and the sphere
---
## Definition

Take the product of the [product of the circle and the sphere](../circle-cross-sphere/index.md)
with the [closed unit interval](../unit-interval/index.md).

## Description

Sliding the interval coordinate to zero gives a deformation retraction
onto the base. The points at the two ends of the cylinder can be missed
by arbitrarily small perturbations of the identity. This distinguishes
them from interior points, so the cylinder is [not homogeneous](homogeneous.md).
