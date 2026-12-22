---
name: Cylinder on the product of the projective plane, the acyclic binary icosahedral 2-complex and the three-sphere
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: TopologyByExample.SuspensionSpheres.PK3Cyl.nonempty}
lean:
  type: TopologyByExample.SuspensionSpheres.PK3Cyl
  module: TopologyByExample.Spaces.SuspensionSphereGadgets
forms:
  subject: the cylinder on the product of the projective plane, the acyclic binary icosahedral 2-complex and the three-sphere
---
## Definition

Let $K$ be the [acyclic binary icosahedral 2-complex](../poincare-homology-sphere-minus-open-ball/index.md), the geometric realisation of the order complex of a finite partial order, and let $Y = \mathbb{RP}^2 \times K \times S^3$ be its product with the [real projective plane](../real-projective-plane/index.md) and the [three-sphere](../three-sphere/index.md). Take the product $Y \times [0,1]$ with the [closed unit interval](../unit-interval/index.md).

## Description

Sliding the interval coordinate to zero gives a deformation retraction onto $Y$. The cylinder has [finitely many homeomorphism orbits](finitely-many-orbits.md) but is [not homogeneous](homogeneous.md).
