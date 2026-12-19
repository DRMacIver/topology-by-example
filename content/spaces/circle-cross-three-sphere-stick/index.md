---
name: Product of the circle and the three-sphere with an attached interval
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: TopologyByExample.CWGadgetVariants.CircleThreeStick
  module: TopologyByExample.Spaces.CWGadgetVariants
forms:
  subject: the product of the circle and the three-sphere with an attached interval
---
## Definition

Choose a vertex in a finite CW structure on the
[product of the circle and the three-sphere](../circle-cross-three-sphere/index.md).
Identify it with one endpoint of a closed interval, using the quotient topology.

## Description

Contracting the interval to the vertex gives a deformation retraction onto
the product. Every [homeomorphism fixes the vertex](homeomorphism-fixed-point-property.md),
but there is a [continuous map without fixed points](fixed-point-property.md).
