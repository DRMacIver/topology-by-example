---
name: The product of the wedge of the circle and the acyclic binary icosahedral 2-complex and the three-sphere with an oscillating mapping cylinder
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: TopologyByExample.CircleWedgeGadgets.BS3Osc
  module: TopologyByExample.Spaces.CircleWedgeGadgets
forms:
  subject: the product of the wedge of the circle and the acyclic binary icosahedral 2-complex and the three-sphere with an oscillating mapping cylinder
---
## Definition

Let $K$ be the [acyclic binary icosahedral
2-complex](../poincare-homology-sphere-minus-open-ball/index.md), the geometric realisation of the
order complex of a finite partial order. Let $B = S^1 \vee K$ be its wedge with the
[circle](../circle/index.md), formed by identifying the point $1$ of the circle with a vertex of
$K$ and taking the quotient topology. Let $Y = B \times S^3$ be its product with the
[three-sphere](../three-sphere/index.md). Choose a vertex in a finite CW structure on $Y$.
Identify this vertex with the left endpoint of the base of the [oscillating mapping
cylinder](../oscillating-cylinder/index.md) and give the resulting wedge the quotient topology.

## Description

Shrink the cylinder vertically to its base, then contract the base interval to its left endpoint.
This gives a strong deformation retraction of the wedge onto $Y$. The space obtained by attaching
the cylinder has [infinitely many homeomorphism orbits](finitely-many-orbits.md), and every
homeomorphism [fixes the cylinder’s attaching point](homeomorphism-fixed-point-property.md).
