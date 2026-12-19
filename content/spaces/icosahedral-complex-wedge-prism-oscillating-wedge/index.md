---
name: Prism over the wedge of two acyclic binary icosahedral 2-complexes with an oscillating mapping cylinder
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: TopologyByExample.IcosahedralWitnesses.WedgeOsc
  module: TopologyByExample.Spaces.IcosahedralComplexCW
forms:
  subject: the prism over the wedge of two acyclic binary icosahedral 2-complexes with an oscillating mapping cylinder
---
## Definition

Let $B$ be the [wedge of two acyclic binary icosahedral 2-complexes](../wedge-two-acyclic-icosahedral-complexes/index.md), the geometric realisation of the order complex of a
finite partial order. Choose a vertex in a finite CW structure on the prism $[0,1] \times B$. Identify this vertex
with the left endpoint of the base of the
[oscillating mapping cylinder](../oscillating-cylinder/index.md)
and give the resulting space the quotient topology.

## Description

Shrink the cylinder vertically to its base, then contract the base interval
to its left endpoint. This gives a strong deformation retraction of the
space onto the prism, which deformation retracts onto $B$. The space has
[infinitely many homeomorphism orbits](finitely-many-orbits.md), every homeomorphism
[fixes the common vertex](homeomorphism-fixed-point-property.md), and every continuous self-map
[has a fixed point](fixed-point-property.md).
