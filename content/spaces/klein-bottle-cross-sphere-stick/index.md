---
name: Product of the Klein bottle and the two-sphere with an attached interval
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: "TopologyByExample.KleinProducts.Sphere.Stick"
  module: TopologyByExample.Spaces.CWKleinProducts
forms:
  subject: the product of the Klein bottle and the two-sphere with an attached interval
---
## Definition

Identify a point of the [product of the Klein bottle and the two-sphere](../klein-bottle-cross-sphere/index.md)
with one endpoint of a closed unit interval, using the quotient topology.

## Description

The product is a deformation retract. The attachment point is
[fixed by every homeomorphism](homeomorphism-fixed-point-property.md),
although a [continuous self-map can be fixed-point-free](fixed-point-property.md).
