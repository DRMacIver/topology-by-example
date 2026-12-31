---
name: Product of the circle and the seven-sphere
aliases: ['$S^1 \times S^7$']
construction:
  operator: product
  args: [circle, seven-sphere]
lean:
  type: "Circle × TopologyByExample.EuclSphere 7"
  module: TopologyByExample.Spaces.SevenSphere.Products
forms:
  subject: 'the product $S^1 \times S^7$'
---
## Definition

The **product of the circle and the seven-sphere** is the space $S^1\times S^7$
with the product topology on the [circle](../circle/index.md) and the
[seven-sphere](../seven-sphere/index.md).

## Description

The usual multiplication on the circle and octonion multiplication on
the seven-sphere make $S^1\times S^7$ an
[H-space](../../theorems/product-h-space.md). It is
[homogeneous](../../theorems/product-homogeneous.md) since both factors are.
The product [admits no topological group structure](admits-topological-group-structure.md).
It has [torsion-free integral homology](torsion-free-homology.md).
