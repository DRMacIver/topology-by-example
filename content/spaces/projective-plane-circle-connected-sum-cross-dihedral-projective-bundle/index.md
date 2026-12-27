---
name: 'Product of $\mathbb{CP}^2\mathbin{\#}(S^1\times S^3)$ and the dihedral bundle'
construction:
  operator: product
  args: [projective-plane-circle-connected-sum, dihedral-projective-bundle]
lean:
  type: "TopologyByExample.CWConnectedSum.Projective.M × TopologyByExample.CWDihedral.B"
  module: TopologyByExample.Spaces.CWConnectedSumProducts
forms:
  subject: 'the product of $\mathbb{CP}^2\mathbin{\#}(S^1\times S^3)$ and the dihedral bundle'
---
## Definition

Give the Cartesian product of the [connected sum $M=\mathbb{CP}^2\mathbin{\#}(S^1\times S^3)$](../projective-plane-circle-connected-sum/index.md)
and [the dihedral bundle](../dihedral-projective-bundle/index.md) the product topology.

## Description

This [homogeneous product](../../theorems/product-homogeneous.md)
has [fundamental group](../../theorems/product-abelian-fundamental-group.md)
$\mathbb Z\times D_8$, by the calculations for
[$M$](../projective-plane-circle-connected-sum/results/fundamental-group.md) and
[the dihedral bundle](../dihedral-projective-bundle/finite-fundamental-group.md). Here $D_8$ has order eight.
[Every homeomorphism fixes a point](homeomorphism-fixed-point-property.md),
although there is a [fixed-point-free continuous self-map](fixed-point-property.md).
