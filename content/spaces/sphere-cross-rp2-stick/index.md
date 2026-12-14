---
name: Product of the two-sphere and the real projective plane with an attached interval
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: "TopologyByExample.SphereManifolds.RealProjectivePlane.Stick"
  module: TopologyByExample.Spaces.CWSphereManifolds
forms:
  subject: the product of the two-sphere and the real projective plane with an attached interval
---
## Definition

Identify a point of the [product of the two-sphere and the real projective plane](../sphere-cross-rp2/index.md)
with one endpoint of a closed unit interval, using the quotient topology.

## Description

The product is a deformation retract. The attachment point is
[fixed by every homeomorphism](homeomorphism-fixed-point-property.md),
although a [continuous self-map can be fixed-point-free](fixed-point-property.md).
