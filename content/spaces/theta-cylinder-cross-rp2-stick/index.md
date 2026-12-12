---
name: Product of the cylinder on the theta graph and the real projective plane with an attached interval
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: "TopologyByExample.GraphManifoldSticks.RealProjectivePlane.Stick"
  module: TopologyByExample.Spaces.CWGraphManifoldSticks
forms:
  subject: the product of the cylinder on the theta graph and the real projective plane with an attached interval
---
## Definition

Choose a vertex in a finite CW structure on the
[product of the cylinder on the theta graph and the real projective plane](../theta-cylinder-cross-rp2/index.md).
Identify it with one endpoint of a closed interval, using the quotient topology.

## Description

Contracting the interval to the vertex gives a deformation retraction onto
the product. Every [homeomorphism fixes the vertex](homeomorphism-fixed-point-property.md),
but there is a [continuous map without fixed points](fixed-point-property.md).
