---
name: Product of the figure-eight and the sphere with an attached interval
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: "TopologyByExample.GraphManifoldSticks.Sphere.Stick"
  module: TopologyByExample.Spaces.CWGraphManifoldSticks
forms:
  subject: the product of the figure-eight and the sphere with an attached interval
---
## Definition

Choose a vertex in a finite CW structure on the
[product of the figure-eight and the sphere](../figure-eight-cross-sphere/index.md).
Identify it with one endpoint of a closed interval, using the quotient topology.

## Description

Contracting the interval to the vertex gives a deformation retraction onto
the product. Every [homeomorphism fixes the vertex](homeomorphism-fixed-point-property.md),
but there is a [continuous map without fixed points](fixed-point-property.md).
