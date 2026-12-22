---
name: Prism over the product of the figure-eight, the suspended projective plane and the sphere with paired oscillating cylinders
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: TopologyByExample.SuspensionSpheres.ESP2Paired
  module: TopologyByExample.Spaces.SuspensionSphereGadgets
forms:
  subject: the prism over the product of the figure-eight, the suspended projective plane and the sphere with paired oscillating cylinders
---
## Definition

Let $Y = F_8 \times \Sigma\mathbb{RP}^2 \times S^2$ be the product of the [figure-eight](../figure-eight/index.md), the [suspended projective plane](../suspended-projective-plane/index.md) and the [sphere](../sphere/index.md). Choose a vertex $a$ in a finite CW structure on $Y$. In the prism $Y\times[0,1]$ mark the two points $(a,0)$ and $(a,1)$. Attach a copy of the [oscillating mapping cylinder](../oscillating-cylinder/index.md) at each marked point by identifying the left endpoint of its base with that point. Give the union the quotient topology.

## Description

Shrink both attached cylinders vertically to their bases, then contract each base interval to its left endpoint. This leaves the prism, which deformation retracts onto $Y$ at height zero. The union has [infinitely many homeomorphism orbits](finitely-many-orbits.md) and a [fixed-point-free homeomorphism](homeomorphism-fixed-point-property.md).
