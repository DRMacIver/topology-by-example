---
name: Product of the real projective plane and the rationally acyclic small cover
construction:
  operator: product
  args: [real-projective-plane, rationally-acyclic-small-cover]
lean:
  type: "TopologyByExample.RealProjectivePlane × TopologyByExample.CubeManifold.Small"
  module: TopologyByExample.Spaces.SmallCover.Products
forms:
  subject: the product of the real projective plane and the rationally acyclic small cover
---
## Definition

Give the product $\mathbb{RP}^2\times U$ of the
[real projective plane](../real-projective-plane/index.md)
and the [rationally acyclic small cover](../rationally-acyclic-small-cover/index.md)
the product topology.

## Description

This [homogeneous product](../../theorems/product-homogeneous.md)
is [rationally acyclic](rationally-acyclic.md), hence has the
[fixed-point property](../../theorems/cw-compact-rationally-acyclic-implies-fixed-point-property.md).
Its [fundamental group](../../theorems/product-abelian-fundamental-group.md)
contains both the [nonabelian fundamental group of $U$](../rationally-acyclic-small-cover/abelian-fundamental-group.md)
and a [cyclic group of order two](../real-projective-plane/finite-fundamental-group.md).
