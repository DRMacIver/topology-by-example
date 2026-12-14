---
name: Cylinder on the product of the Klein bottle and the real projective plane
construction:
  operator: product
  args: [klein-bottle-cross-rp2, unit-interval]
lean:
  type: "(TopologyByExample.CWKleinBottle × TopologyByExample.RealProjectivePlane) × unitInterval"
  module: TopologyByExample.Spaces.CWKleinProducts
forms:
  subject: the cylinder on the product of the Klein bottle and the real projective plane
---
## Definition

Take the product of the [product of the Klein bottle and the real projective plane](../klein-bottle-cross-rp2/index.md)
with the [closed unit interval](../unit-interval/index.md).

## Description

Sliding the interval coordinate to zero deformation retracts the cylinder
onto its base. Points on the ends can be omitted by arbitrarily small
perturbations of the identity, so the cylinder is [not homogeneous](homogeneous.md).
