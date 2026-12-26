---
name: 'Product of $\mathbb{HP}^2\mathbin{\#}(S^3\times S^5)$ and the dihedral bundle'
construction:
  operator: product
  args: [quaternionic-projective-plane-sphere-connected-sum, dihedral-projective-bundle]
lean:
  type: "TopologyByExample.CWConnectedSum.Quaternionic.M × TopologyByExample.CWDihedral.B"
  module: TopologyByExample.Spaces.CWQuaternionProducts
forms:
  subject: 'the product of $\mathbb{HP}^2\mathbin{\#}(S^3\times S^5)$ and the dihedral bundle'
---
## Definition

Give the Cartesian product of the
[connected sum $\mathbb{HP}^2\mathbin{\#}(S^3\times S^5)$](../quaternionic-projective-plane-sphere-connected-sum/index.md)
and the [dihedral bundle](../dihedral-projective-bundle/index.md)
the product topology.

## Description

The [first factor is simply connected](../quaternionic-projective-plane-sphere-connected-sum/simply-connected.md),
so the [fundamental group of the product](../../theorems/product-abelian-fundamental-group.md)
is the [dihedral group of order eight](../dihedral-projective-bundle/finite-fundamental-group.md).
This [homogeneous space](../../theorems/product-homogeneous.md)
has a [fixed-point-free self-map](fixed-point-property.md), although
[every homeomorphism has a fixed point](homeomorphism-fixed-point-property.md).
