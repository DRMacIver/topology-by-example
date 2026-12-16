---
name: Klein bottle prism with paired oscillating cylinders
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: TopologyByExample.CWKleinBottle.Double
  module: TopologyByExample.Spaces.CWComplexes.Bundle07
forms:
  subject: the Klein bottle prism with paired oscillating cylinders
---
## Definition

Choose a vertex $p$ in a finite CW structure on the
[Klein bottle](../klein-bottle/index.md) $K$. Start with the
[cylinder](../klein-bottle-cylinder/index.md) $K\times[0,1]$.
Attach a copy of the
[oscillating mapping cylinder](../oscillating-cylinder/index.md)
at each of $(p,0)$ and $(p,1)$ by identifying the left endpoint of
its base with the indicated point. Use the quotient topology.

## Description

Lower each attached cylinder onto its base and contract that interval
to the point of attachment. Then contract the interval factor of the
prism. This gives a deformation retraction onto the Klein bottle.
There are [infinitely many homeomorphism orbits](finitely-many-orbits.md)
and a [fixed-point-free homeomorphism](homeomorphism-fixed-point-property.md)
exchanging the two attachments.
