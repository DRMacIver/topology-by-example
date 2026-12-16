---
name: Klein bottle with an attached interval
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: TopologyByExample.CWKleinBottle.Stick
  module: TopologyByExample.Spaces.CWComplexes.Bundle07
forms:
  subject: the Klein bottle with an attached interval
---
## Definition

Attach the endpoint $0$ of the [unit interval](../unit-interval/index.md)
to the image of the origin in the [Klein bottle](../klein-bottle/index.md),
using the quotient topology.

## Description

Contracting the interval to its initial endpoint retracts the space
onto the Klein bottle by a deformation fixing that summand throughout.
Every [homeomorphism fixes the attachment point](homeomorphism-fixed-point-property.md)
but a [continuous self-map can be fixed-point-free](fixed-point-property.md).
