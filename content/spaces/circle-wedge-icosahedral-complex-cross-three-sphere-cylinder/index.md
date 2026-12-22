---
name: Cylinder on the product of the wedge of the circle and the acyclic binary icosahedral 2-complex and the three-sphere
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: TopologyByExample.CircleWedgeGadgets.BS3Cyl.nonempty}
lean:
  type: TopologyByExample.CircleWedgeGadgets.BS3Cyl
  module: TopologyByExample.Spaces.CircleWedgeGadgets
forms:
  subject: cylinder on the product of the wedge of the circle and the acyclic binary icosahedral 2-complex and the three-sphere
---
## Definition

Let $K$ be the [acyclic binary icosahedral
2-complex](../poincare-homology-sphere-minus-open-ball/index.md), the geometric realisation of the
order complex of a finite partial order. Let $B = S^1 \vee K$ be its wedge with the
[circle](../circle/index.md), formed by identifying the point $1$ of the circle with a vertex of
$K$ and taking the quotient topology. Let $Y = B \times S^3$ be its product with the
[three-sphere](../three-sphere/index.md). Take the product $Y \times [0,1]$ with the [closed
unit interval](../unit-interval/index.md).

## Description

Sliding the interval coordinate to zero gives a deformation retraction onto $Y$. The cylinder has
[finitely many homeomorphism orbits](finitely-many-orbits.md) but is [not
homogeneous](homogeneous.md).
