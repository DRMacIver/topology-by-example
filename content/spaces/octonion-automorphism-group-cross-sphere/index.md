---
name: Product of the octonion automorphism group and the two-sphere
aliases: ['$G_2\times S^2$']
construction:
  operator: product
  args: [octonion-automorphism-group, sphere]
lean:
  type: "TopologyByExample.CWGTwo.G × TopologyByExample.EuclSphere 2"
  module: TopologyByExample.Spaces.CWGProduct
forms:
  subject: the product of the octonion automorphism group and the two-sphere
---
## Definition

Give the Cartesian product $G_2\times S^2$ of the
[octonion automorphism group](../octonion-automorphism-group/index.md)
and the [two-sphere](../sphere/index.md) the product topology.

## Description

Both [$G_2$](../octonion-automorphism-group/simply-connected.md) and
[$S^2$](../sphere/simply-connected.md) are simply connected, so their
[product is simply connected](../../theorems/product-simply-connected.md).
An [order-two class of $G_2$](../octonion-automorphism-group/torsion-free-homology.md)
retains order two in the product under the inclusion obtained by
[fixing a point of the sphere](../../theorems/product-torsion-free-homology-reflects.md).
The product [admits no H-space structure](../../theorems/product-h-space.md),
since [the sphere admits none](../sphere/h-space.md).
