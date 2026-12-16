---
name: Product of the two-sphere and the real projective plane with an attached interval
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: "TopologyByExample.SphereManifolds.RealProjectivePlane.Stick"
  module: TopologyByExample.Spaces.CWComplexes.Bundle07
forms:
  subject: the product of the two-sphere and the real projective plane with an attached interval
---
## Definition

Identify a point of the [product of the two-sphere and the real projective plane](../sphere-cross-rp2/index.md)
with one endpoint of a closed unit interval, using the quotient topology.
The [two-sphere](../sphere/bihomogeneous.md) and the
[real projective plane](../real-projective-plane/bihomogeneous.md) are bihomogeneous, hence
[homogeneous](../../theorems/bihomogeneous-implies-homogeneous.md), so their product is
[homogeneous](../../theorems/product-homogeneous.md), and up to homeomorphism the space does
not depend on the point chosen.

## Description

The product is a deformation retract. The attachment point is
[fixed by every homeomorphism](homeomorphism-fixed-point-property.md),
although a [continuous self-map can be fixed-point-free](fixed-point-property.md).
