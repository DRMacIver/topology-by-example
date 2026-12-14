---
name: Cylinder on the product of the Klein bottle and the two-sphere
construction:
  operator: product
  args: [klein-bottle-cross-sphere, unit-interval]
lean:
  type: "(TopologyByExample.CWKleinBottle × TopologyByExample.EuclSphere 2) × unitInterval"
  module: TopologyByExample.Spaces.CWKleinProducts
forms:
  subject: the cylinder on the product of the Klein bottle and the two-sphere
---
## Definition

Take the product of the [product of the Klein bottle and the two-sphere](../klein-bottle-cross-sphere/index.md)
with the [closed unit interval](../unit-interval/index.md).

## Description

Sliding the interval coordinate to zero deformation retracts the cylinder
onto its base. Points on the ends can be omitted by arbitrarily small
perturbations of the identity, so the cylinder is [not homogeneous](homogeneous.md).
