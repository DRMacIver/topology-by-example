---
name: Product of the complex and real projective planes and the rationally acyclic small cover
construction:
  operator: product
  args: [complex-projective-plane, real-projective-plane-cross-rationally-acyclic-small-cover]
lean:
  type: "TopologyByExample.ComplexPlane.Plane × (TopologyByExample.RealProjectivePlane × TopologyByExample.CubeManifold.Small)"
  module: TopologyByExample.Spaces.SmallCover.Products
forms:
  subject: the product of the complex and real projective planes and the rationally acyclic small cover
---
## Definition

Give $\mathbb{CP}^2\times(\mathbb{RP}^2\times U)$ the product
topology, where the first factor is the
[complex projective plane](../complex-projective-plane/index.md)
and the second is the [product of the real projective plane and the small cover](../real-projective-plane-cross-rationally-acyclic-small-cover/index.md).

## Description

The product is [homogeneous](../../theorems/product-homogeneous.md)
and has the [fixed-point property](fixed-point-property.md).
Its [fundamental group](../../theorems/product-abelian-fundamental-group.md)
contains a [cyclic group of order two](../real-projective-plane/finite-fundamental-group.md)
and the [nonabelian group](../rationally-acyclic-small-cover/abelian-fundamental-group.md)
of the small cover.
