---
name: Product of the circle and the octonion automorphism group
aliases: ['$S^1\times G_2$']
construction:
  operator: product
  args: [circle, octonion-automorphism-group]
lean:
  type: "Circle × TopologyByExample.CWGTwo.G"
  module: TopologyByExample.Spaces.CWGSpace
forms:
  subject: the product of the circle and the octonion automorphism group
---
## Definition

Give the Cartesian product $S^1\times G_2$ of the
[circle](../circle/index.md) and the
[octonion automorphism group](../octonion-automorphism-group/index.md)
the product topology.

## Description

This [topological group](admits-topological-group-structure.md) has
[infinite fundamental group](../../theorems/product-finite-fundamental-group.md)
since the [circle has fundamental group $\mathbb Z$](../circle/results/fundamental-group.md).
An [order-two class of $G_2$](../octonion-automorphism-group/torsion-free-homology.md)
survives in degree five by the
[split injection from a factor](../../theorems/product-torsion-free-homology-reflects.md).
