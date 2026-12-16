---
name: Suspension of the real projective plane with an oscillating mapping cylinder
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: TopologyByExample.Wild.WSuspendedPlane.nonempty}
lean:
  type: TopologyByExample.Wild.WSuspendedPlane
  module: TopologyByExample.Spaces.CWComplexes.Bundle07
forms:
  subject: the suspension of the real projective plane with an oscillating mapping cylinder
---
## Definition

Choose a vertex in a finite cell structure on the
[suspension of the real projective plane](../suspended-projective-plane/index.md).
Identify it with the left endpoint of the base interval of the
[oscillating mapping cylinder](../oscillating-cylinder/index.md).
Give this wedge the quotient topology.

## Description

Push the cylinder down onto its base interval and then contract the
interval to its left endpoint. This gives a strong deformation retraction
onto the suspension. The wedge remains [simply connected](simply-connected.md)
and has [infinitely many homeomorphism orbits](finitely-many-orbits.md).
