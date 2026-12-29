---
name: Product of the circle, the octonion automorphism group and four seven-spheres
aliases: ['$S^1\times G_2\times(S^7)^4$']
construction:
  operator: product
  args: [circle, octonion-automorphism-group-cross-seven-sphere-fourth-power]
lean:
  type: "Circle × TopologyByExample.CWGTwo.SevenProduct.Space"
  module: TopologyByExample.Spaces.OctonionProducts.Products
forms:
  subject: 'the product $S^1\times G_2\times(S^7)^4$'
---
## Definition

Let $X$ be [the product of the octonion automorphism group and four seven-spheres](../octonion-automorphism-group-cross-seven-sphere-fourth-power/index.md).
Give $S^1\times X$ the product topology from the [circle](../circle/index.md) and $X$.

## Description

The product is a [homogeneous](../../theorems/product-homogeneous.md)
[H-space](../../theorems/product-h-space.md).
Its fifth integral homology contains an element of order two, inherited
[from $G_2$](../octonion-automorphism-group/torsion-free-homology.md)
by [inclusion with fixed coordinates](../../theorems/product-torsion-free-homology-reflects.md).
The circle factor [does not give a compatible topological group structure](admits-topological-group-structure.md).
