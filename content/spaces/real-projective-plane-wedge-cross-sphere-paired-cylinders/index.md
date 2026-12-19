---
name: Prism over the product of the wedge of two real projective planes and the sphere with paired oscillating cylinders
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: TopologyByExample.ProjectiveWedgeGadgets.RWS2Paired
  module: TopologyByExample.Spaces.ProjectiveWedgeGadgets
forms:
  subject: the prism over the product of the wedge of two real projective planes and the sphere with paired oscillating cylinders
---
## Definition

Let $W = \mathbb{RP}^2 \vee \mathbb{RP}^2$ be the wedge of two copies of the [real projective plane](../real-projective-plane/index.md) joined at a point, a compact CW-complex in which the common point is a vertex. Let $Y = W \times S^2$ be its product with the [sphere](../sphere/index.md). Choose a vertex $a$ in a finite CW structure on $Y$. In the prism $Y\times[0,1]$ mark the two points $(a,0)$ and $(a,1)$. Attach a copy of the [oscillating mapping cylinder](../oscillating-cylinder/index.md) at each marked point by identifying the left endpoint of its base with that point. Give the union the quotient topology.

## Description

Shrink both attached cylinders vertically to their bases, then contract each base interval to its left endpoint. This leaves the prism, which deformation retracts onto $Y$ at height zero. The union has [infinitely many homeomorphism orbits](finitely-many-orbits.md) and a [fixed-point-free homeomorphism](homeomorphism-fixed-point-property.md).
