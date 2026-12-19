---
name: Complex projective plane
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: TopologyByExample.ComplexPlane.plane_nonempty}
lean:
  type: TopologyByExample.ComplexPlane.Plane
  module: TopologyByExample.Theorems.Consolidated.ComplexPlane
forms:
  subject: the complex projective plane
---
## Definition

The complex projective plane is the set of complex lines through the origin in $\mathbb{C}^3$,
with the quotient topology from $\mathbb{C}^3\setminus\{0\}$. Two nonzero vectors give the same
point when one is a complex multiple of the other.

## Description

The complex projective line, a copy of the two-sphere, sits inside it as the line at infinity, and
its complement is a copy of $\mathbb{C}^2$, an open four-cell. So the plane is a
[compact](compact.md) [CW-complex](cw-complex.md) with one cell in each of the dimensions $0$, $2$
and $4$. Projective linear transformations act [transitively](homogeneous.md), and every
continuous self-map [has a fixed point](fixed-point-property.md).
