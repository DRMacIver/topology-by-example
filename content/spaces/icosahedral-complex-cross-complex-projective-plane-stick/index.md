---
name: The product of the acyclic binary icosahedral 2-complex and the complex projective plane with an attached arc
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: TopologyByExample.AcyclicProductGadgets.KPStick
  module: TopologyByExample.Spaces.AcyclicProductGadgets
forms:
  subject: the product of the acyclic binary icosahedral 2-complex and the complex projective plane with an attached arc
---
## Definition

Let $K$ be the [acyclic binary icosahedral
2-complex](../poincare-homology-sphere-minus-open-ball/index.md), the geometric realisation of the
order complex of a finite partial order. Let $Y = K \times \mathbb{CP}^2$ be its product
with the [complex projective plane](../complex-projective-plane/index.md). Choose a vertex in a
finite CW structure on $Y$ and attach the closed unit interval by identifying $0$ with it. Give
the union the quotient topology.

## Description

Contracting the arc to its attaching point is a deformation retraction onto $Y$. Every continuous
self-map [has a fixed point](fixed-point-property.md), there are [finitely many homeomorphism
orbits](finitely-many-orbits.md), and the space is [not homogeneous](homogeneous.md).
