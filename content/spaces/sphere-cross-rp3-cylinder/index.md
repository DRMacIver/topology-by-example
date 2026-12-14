---
name: Cylinder on the product of the two-sphere and the real projective three-space
construction:
  operator: product
  args: [sphere-cross-rp3, unit-interval]
lean:
  type: "(TopologyByExample.EuclSphere 2 × TopologyByExample.RealProjectiveThreeSpace) × unitInterval"
  module: TopologyByExample.Spaces.CWSphereManifolds
forms:
  subject: the cylinder on the product of the two-sphere and the real projective three-space
---
## Definition

Take the product of the [product of the two-sphere and the real projective three-space](../sphere-cross-rp3/index.md)
with the [closed unit interval](../unit-interval/index.md).

## Description

Sliding the interval coordinate to zero deformation retracts the cylinder
onto its base. Points on the ends can be omitted by arbitrarily small
perturbations of the identity, so the cylinder is [not homogeneous](homogeneous.md).
