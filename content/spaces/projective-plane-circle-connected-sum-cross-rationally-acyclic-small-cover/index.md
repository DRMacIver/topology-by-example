---
name: 'Product of $\mathbb{CP}^2\mathbin{\#}(S^1\times S^3)$ and the rationally acyclic small cover'
construction:
  operator: product
  args: [projective-plane-circle-connected-sum, rationally-acyclic-small-cover]
lean:
  type: "TopologyByExample.CWConnectedSum.Projective.M × TopologyByExample.CubeManifold.Small"
  module: TopologyByExample.Spaces.SmallCover.Products
forms:
  subject: 'the product of $\mathbb{CP}^2\mathbin{\#}(S^1\times S^3)$ and the rationally acyclic small cover'
---
## Definition

Give the Cartesian product of the
[connected sum $M=\mathbb{CP}^2\mathbin{\#}(S^1\times S^3)$](../projective-plane-circle-connected-sum/index.md)
and the [rationally acyclic small cover $U$](../rationally-acyclic-small-cover/index.md)
the product topology.

## Description

This [homogeneous product](../../theorems/product-homogeneous.md)
has a [fixed-point-free continuous self-map](fixed-point-property.md),
yet [every homeomorphism fixes a point](homeomorphism-fixed-point-property.md).
Its [fundamental group](../../theorems/product-abelian-fundamental-group.md)
is the product of [an infinite cyclic group](../projective-plane-circle-connected-sum/results/fundamental-group.md)
and the [nonabelian fundamental group of $U$](../rationally-acyclic-small-cover/abelian-fundamental-group.md).
