---
name: Cylinder on the product of the two-sphere and the three-sphere
construction:
  operator: product
  args: [sphere-cross-three-sphere, unit-interval]
lean:
  type: "(TopologyByExample.EuclSphere 2 × TopologyByExample.ThreeSphere) × unitInterval"
  module: TopologyByExample.Spaces.CWComplexes.Bundle07
forms:
  subject: the cylinder on the product of the two-sphere and the three-sphere
---
## Definition

Take the product of the [product of the two-sphere and the three-sphere](../sphere-cross-three-sphere/index.md)
with the [closed unit interval](../unit-interval/index.md).

## Description

Sliding the interval coordinate to zero deformation retracts the cylinder
onto its base. Points on the ends can be omitted by arbitrarily small
perturbations of the identity, so the cylinder is [not homogeneous](homogeneous.md).
