---
name: 'Product of $\mathbb{HP}^2\mathbin{\#}(S^3\times S^5)$ and the real projective plane'
construction:
  operator: product
  args: [quaternionic-projective-plane-sphere-connected-sum, real-projective-plane]
lean:
  type: "TopologyByExample.CWConnectedSum.Quaternionic.M × TopologyByExample.RealProjectivePlane"
  module: TopologyByExample.Spaces.CWQuaternionProducts
forms:
  subject: 'the product of $\mathbb{HP}^2\mathbin{\#}(S^3\times S^5)$ and the real projective plane'
---
## Definition

Give the Cartesian product of the
[connected sum $\mathbb{HP}^2\mathbin{\#}(S^3\times S^5)$](../quaternionic-projective-plane-sphere-connected-sum/index.md)
and the [real projective plane](../real-projective-plane/index.md)
the product topology.

## Description

The [first factor is simply connected](../quaternionic-projective-plane-sphere-connected-sum/simply-connected.md),
so the [fundamental group of the product](../../theorems/product-abelian-fundamental-group.md)
is the [cyclic group of order two](../real-projective-plane/finite-fundamental-group.md).
The space is [homogeneous](../../theorems/product-homogeneous.md).
[Every homeomorphism fixes a point](homeomorphism-fixed-point-property.md),
and [some continuous self-map has no fixed point](fixed-point-property.md).
