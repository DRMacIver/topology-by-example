---
name: Klein bottle with an oscillating mapping cylinder
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: TopologyByExample.CWKleinBottle.Single
  module: TopologyByExample.Spaces.CWComplexes.Bundle07
forms:
  subject: the Klein bottle with an oscillating mapping cylinder
---
## Definition

Choose a vertex of a finite CW structure on the
[Klein bottle](../klein-bottle/index.md). Identify it with the left
endpoint of the base of the
[oscillating mapping cylinder](../oscillating-cylinder/index.md)
and give the wedge the quotient topology.

## Description

Shrink the oscillating cylinder to its base by lowering its height,
then contract the base to the common vertex. This deformation retracts
the space onto the Klein bottle. The attachment introduces
[infinitely many homeomorphism orbits](finitely-many-orbits.md).
