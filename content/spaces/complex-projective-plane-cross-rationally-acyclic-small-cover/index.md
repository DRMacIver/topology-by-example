---
name: Product of the complex projective plane and the rationally acyclic small cover
construction:
  operator: product
  args: [complex-projective-plane, rationally-acyclic-small-cover]
lean:
  type: "TopologyByExample.ComplexPlane.Plane × TopologyByExample.CubeManifold.Small"
  module: TopologyByExample.Spaces.SmallCover.Products
forms:
  subject: the product of the complex projective plane and the rationally acyclic small cover
---
## Definition

Give the product $\mathbb{CP}^2\times U$ of the
[complex projective plane](../complex-projective-plane/index.md)
and the [rationally acyclic small cover](../rationally-acyclic-small-cover/index.md)
the product topology.

## Description

The product is [homogeneous](../../theorems/product-homogeneous.md)
and has the [fixed-point property](fixed-point-property.md).
Since the plane is [simply connected](../complex-projective-plane/simply-connected.md),
the [fundamental group](../../theorems/product-abelian-fundamental-group.md)
is that of $U$. It is [nonabelian](../rationally-acyclic-small-cover/abelian-fundamental-group.md)
and [torsion-free](../../theorems/cw-compact-connected-aspherical-implies-torsion-free-pi1.md).
