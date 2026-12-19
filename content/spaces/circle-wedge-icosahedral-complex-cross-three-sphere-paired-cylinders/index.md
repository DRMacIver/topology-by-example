---
name: Prism over the product of the wedge of the circle and the acyclic binary icosahedral 2-complex and the three-sphere with paired oscillating cylinders
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: TopologyByExample.CircleWedgeGadgets.BS3Paired
  module: TopologyByExample.Spaces.CircleWedgeGadgets
forms:
  subject: prism over the product of the wedge of the circle and the acyclic binary icosahedral 2-complex and the three-sphere with paired oscillating cylinders
---
## Definition

Let $K$ be the [acyclic binary icosahedral
2-complex](../poincare-homology-sphere-minus-open-ball/index.md), the geometric realisation of the
order complex of a finite partial order. Let $B = S^1 \vee K$ be its wedge with the
[circle](../circle/index.md), formed by identifying the point $1$ of the circle with a vertex of
$K$ and taking the quotient topology. Let $Y = B \times S^3$ be its product with the
[three-sphere](../three-sphere/index.md). Choose a vertex $a$ in a finite CW structure on $Y$. In
the prism $Y\times[0,1]$ mark the two points $(a,0)$ and $(a,1)$. Attach a copy of the
[oscillating mapping cylinder](../oscillating-cylinder/index.md) at each marked point by
identifying the left endpoint of its base with that point. Give the union the quotient topology.

## Description

Shrink both attached cylinders vertically to their bases, then contract each base interval to its
left endpoint. This leaves the prism, which deformation retracts onto $Y$ at height zero. The
union has [infinitely many homeomorphism orbits](finitely-many-orbits.md) and a [fixed-point-free
homeomorphism](homeomorphism-fixed-point-property.md).
