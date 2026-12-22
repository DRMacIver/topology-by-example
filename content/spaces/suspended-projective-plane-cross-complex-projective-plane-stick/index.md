---
name: The product of the suspended projective plane and the complex projective plane with an attached arc
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: TopologyByExample.AcyclicProductGadgets.SPPStick
  module: TopologyByExample.Spaces.AcyclicProductGadgets
forms:
  subject: the product of the suspended projective plane and the complex projective plane with an attached arc
---
## Definition

Let $Y = \Sigma\mathbb{RP}^2 \times \mathbb{CP}^2$ be the product of the [suspended projective plane](../suspended-projective-plane/index.md) and the [complex projective plane](../complex-projective-plane/index.md). Choose a vertex in a finite CW structure on $Y$ and attach the closed unit interval by identifying $0$ with it.

## Description

Contracting the arc to its attaching point is a deformation retraction onto $Y$. Every continuous self-map [has a fixed point](fixed-point-property.md), there are [finitely many homeomorphism orbits](finitely-many-orbits.md), and the space is [not homogeneous](homogeneous.md).
