---
name: Cylinder on the product of the suspended projective plane and the three-sphere
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: TopologyByExample.SuspensionSpheres.SP3Cyl.nonempty}
lean:
  type: TopologyByExample.SuspensionSpheres.SP3Cyl
  module: TopologyByExample.Spaces.SuspensionSphereGadgets
forms:
  subject: the cylinder on the product of the suspended projective plane and the three-sphere
---
## Definition

Let $Y = \Sigma\mathbb{RP}^2 \times S^3$ be the product of the [suspended projective plane](../suspended-projective-plane/index.md) and the [three-sphere](../three-sphere/index.md). Take the product $Y \times [0,1]$ with the [closed unit interval](../unit-interval/index.md).

## Description

Sliding the interval coordinate to zero gives a deformation retraction onto $Y$. The cylinder has [finitely many homeomorphism orbits](finitely-many-orbits.md) but is [not homogeneous](homogeneous.md).
