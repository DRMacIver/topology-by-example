---
name: Product of the Klein bottle and the two-sphere with an attached interval
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: "TopologyByExample.KleinProducts.Sphere.Stick"
  module: TopologyByExample.Spaces.CWComplexes.Bundle07
forms:
  subject: the product of the Klein bottle and the two-sphere with an attached interval
---
## Definition

Identify a point of the [product of the Klein bottle and the two-sphere](../klein-bottle-cross-sphere/index.md)
with one endpoint of a closed unit interval, using the quotient topology.
The [Klein bottle](../klein-bottle/homogeneous.md) and the [two-sphere](../sphere/bihomogeneous.md)
are [homogeneous](../../theorems/bihomogeneous-implies-homogeneous.md), so their product is
[homogeneous](../../theorems/product-homogeneous.md), and up to homeomorphism the space does
not depend on the point chosen.

## Description

The product is a deformation retract. The attachment point is
[fixed by every homeomorphism](homeomorphism-fixed-point-property.md),
although a [continuous self-map can be fixed-point-free](fixed-point-property.md).
