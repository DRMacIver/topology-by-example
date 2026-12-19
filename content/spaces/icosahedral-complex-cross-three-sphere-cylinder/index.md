---
name: Cylinder on the product of the acyclic binary icosahedral 2-complex and the three-sphere
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: TopologyByExample.IcosahedralSpheres.KS3Cyl.nonempty}
lean:
  type: TopologyByExample.IcosahedralSpheres.KS3Cyl
  module: TopologyByExample.Spaces.IcosahedralSphereGadgets
forms:
  subject: the cylinder on the product of the acyclic binary icosahedral 2-complex and the three-sphere
---
## Definition

Let $B$ be the [acyclic binary icosahedral 2-complex](../poincare-homology-sphere-minus-open-ball/index.md), the geometric realisation of the order complex of a finite partial order, and let $Y = B \times S^3$ be its product with the [three-sphere](../three-sphere/index.md). Take the product $Y \times [0, 1]$ with the [closed unit interval](../unit-interval/index.md).

## Description

Sliding the interval coordinate to zero gives a deformation retraction onto $Y$. The cylinder has [finitely many homeomorphism orbits](finitely-many-orbits.md) but is [not homogeneous](homogeneous.md).
