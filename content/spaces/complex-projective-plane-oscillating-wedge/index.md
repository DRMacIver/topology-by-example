---
name: Complex projective plane with an oscillating mapping cylinder
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: TopologyByExample.ComplexPlaneWitnesses.PlaneOsc
  module: TopologyByExample.Spaces.CWComplexPlaneWitnesses
forms:
  subject: the complex projective plane with an oscillating mapping cylinder
---
## Definition

Choose a vertex in a finite CW structure on the
[complex projective plane](../complex-projective-plane/index.md). Identify this vertex
with the left endpoint of the base of the
[oscillating mapping cylinder](../oscillating-cylinder/index.md)
and give the resulting wedge the quotient topology.

## Description

Shrink the cylinder vertically to its base, then contract the base interval
to its left endpoint. This gives a strong deformation retraction of the
wedge onto the plane. The wedge has
[infinitely many homeomorphism orbits](finitely-many-orbits.md), every homeomorphism
[fixes the common vertex](homeomorphism-fixed-point-property.md), and every continuous self-map
[has a fixed point](fixed-point-property.md).
