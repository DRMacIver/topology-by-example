---
name: Product of the two-sphere and real projective three-space with an oscillating mapping cylinder
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: TopologyByExample.CWGadgetVariants.SphereP3Osc
  module: TopologyByExample.Spaces.CWGadgetVariants
forms:
  subject: the product of the two-sphere and real projective three-space with an oscillating mapping cylinder
---
## Definition

Choose a vertex in a finite CW structure on the
[product of the sphere and real projective three-space](../sphere-cross-rp3/index.md). Identify this vertex
with the left endpoint of the base of the
[oscillating mapping cylinder](../oscillating-cylinder/index.md)
and give the resulting wedge the quotient topology.

## Description

Shrink the cylinder vertically to its base, then contract the base interval
to its left endpoint. This gives a strong deformation retraction of the
wedge onto the first summand. The wedge has
[infinitely many homeomorphism orbits](finitely-many-orbits.md), and every homeomorphism
[fixes the common vertex](homeomorphism-fixed-point-property.md).
