---
name: Cylinder on the product of the circle, the suspended projective plane and the sphere
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: TopologyByExample.SuspensionSpheres.CSP2Cyl.nonempty}
lean:
  type: TopologyByExample.SuspensionSpheres.CSP2Cyl
  module: TopologyByExample.Spaces.SuspensionSphereGadgets
forms:
  subject: the cylinder on the product of the circle, the suspended projective plane and the sphere
---
## Definition

Let $Y = S^1 \times \Sigma\mathbb{RP}^2 \times S^2$ be the product of the [circle](../circle/index.md), the [suspended projective plane](../suspended-projective-plane/index.md) and the [sphere](../sphere/index.md). Take the product $Y \times [0,1]$ with the [closed unit interval](../unit-interval/index.md).

## Description

Sliding the interval coordinate to zero gives a deformation retraction onto $Y$. The cylinder has [finitely many homeomorphism orbits](finitely-many-orbits.md) but is [not homogeneous](homogeneous.md).
