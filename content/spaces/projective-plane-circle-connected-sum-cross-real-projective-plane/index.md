---
name: 'Product of $\mathbb{CP}^2\mathbin{\#}(S^1\times S^3)$ and the real projective plane'
construction:
  operator: product
  args: [projective-plane-circle-connected-sum, real-projective-plane]
lean:
  type: "TopologyByExample.CWConnectedSum.Projective.M × TopologyByExample.RealProjectivePlane"
  module: TopologyByExample.Spaces.CWConnectedSumProducts
forms:
  subject: 'the product of $\mathbb{CP}^2\mathbin{\#}(S^1\times S^3)$ and the real projective plane'
---
## Definition

Give the Cartesian product of the [connected sum $M=\mathbb{CP}^2\mathbin{\#}(S^1\times S^3)$](../projective-plane-circle-connected-sum/index.md)
and [the real projective plane](../real-projective-plane/index.md) the product topology.

## Description

This [homogeneous product](../../theorems/product-homogeneous.md)
has [fundamental group](../../theorems/product-abelian-fundamental-group.md)
$\mathbb Z\times \mathbb Z/2$, by the calculations for
[$M$](../projective-plane-circle-connected-sum/results/fundamental-group.md) and
[the real projective plane](../real-projective-plane/finite-fundamental-group.md).
[Every homeomorphism fixes a point](homeomorphism-fixed-point-property.md),
although there is a [fixed-point-free continuous self-map](fixed-point-property.md).
