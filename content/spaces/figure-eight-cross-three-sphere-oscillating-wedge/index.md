---
name: Product of the figure-eight and the three-sphere with an oscillating mapping cylinder
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: TopologyByExample.CWGadgetVariants.EightThreeOsc
  module: TopologyByExample.Spaces.CWGadgetVariants
forms:
  subject: the product of the figure-eight and the three-sphere with an oscillating mapping cylinder
---
## Definition

Choose a vertex in a finite CW structure on the
[product of the figure-eight and the three-sphere](../figure-eight-cross-three-sphere/index.md). Identify this vertex
with the left endpoint of the base of the
[oscillating mapping cylinder](../oscillating-cylinder/index.md)
and give the resulting wedge the quotient topology.

## Description

Shrink the cylinder vertically to its base, then contract the base interval
to its left endpoint. This gives a strong deformation retraction of the
wedge onto the first summand. The wedge has
[infinitely many homeomorphism orbits](finitely-many-orbits.md), and every homeomorphism
[fixes the common vertex](homeomorphism-fixed-point-property.md).
