---
name: Product of the octonion automorphism group and four seven-spheres
aliases: ['$G_2\times(S^7)^4$']
construction:
  operator: product
  args: [octonion-automorphism-group, seven-sphere-fourth-power]
lean:
  type: TopologyByExample.CWGTwo.SevenProduct.Space
  module: TopologyByExample.Spaces.OctonionProducts.Products
forms:
  subject: 'the product $G_2\times(S^7)^4$'
---
## Definition

Let $X=G_2\times(S^7)^4$ be the Cartesian product of the
[octonion automorphism group](../octonion-automorphism-group/index.md) and the
[fourth power of the seven-sphere](../seven-sphere-fourth-power/index.md).
Give $X$ the product topology.

## Description

Composition in $G_2$ and multiplication of unit octonions in the remaining
coordinates make $X$ an [H-space](../../theorems/product-h-space.md).
It is [simply connected](../../theorems/product-simply-connected.md)
and [homogeneous](../../theorems/product-homogeneous.md).
The [order-two class in degree five](../octonion-automorphism-group/torsion-free-homology.md)
of $G_2$ survives by
[fixing the four sphere coordinates](../../theorems/product-torsion-free-homology-reflects.md).
The dimension and third integral homology of $X$
[exclude a compatible topological group structure](admits-topological-group-structure.md).
