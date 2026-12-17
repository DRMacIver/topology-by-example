---
name: Product of the circle and the sphere with an attached interval
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: TopologyByExample.CircleSphereStick
  module: TopologyByExample.Spaces.CWThetaProductsTubes
forms:
  subject: the product of the circle and the sphere with an attached interval
---
## Definition

Choose a point of the [product of the circle and the sphere](../circle-cross-sphere/index.md)
and identify it with one endpoint of a closed interval. Give the resulting
space the quotient topology.

## Description

The space deformation retracts onto the product. Every homeomorphism
[fixes the attachment point](homeomorphism-fixed-point-property.md),
although the space has a
[fixed-point-free continuous self-map](fixed-point-property.md).
