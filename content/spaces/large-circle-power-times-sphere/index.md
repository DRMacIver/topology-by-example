---
name: Circle power indexed by all subsets of the real line times the sphere
construction:
  operator: product
  args: [large-circle-power, sphere]
lean:
  type: TopologyByExample.LargeCirclePower.Space × TopologyByExample.SpherePowerProducts.S
  module: TopologyByExample.Spaces.SpherePowerProducts
forms:
  subject: the large circle power times the sphere
---
## Definition

Take the product of the [circle power indexed by all subsets of the real line](../large-circle-power/index.md)
with the [two-sphere](../sphere/index.md).

## Description

This [compact](../../theorems/product-compact.md),
[connected](../../theorems/product-connected.md) space is
[strongly locally homogeneous](strongly-locally-homogeneous.md).
It has [no cut points](../../theorems/product-has-cut-point-subsingleton-factor.md),
so it is [strongly 2-homogeneous](../../theorems/connected-t1-slh-not-cut-point-space-implies-strongly-2-homogeneous.md).

It admits no [topological group structure](../../theorems/admits-group-implies-h-space.md).
An H-space structure on the product would
[give one on each factor](../../theorems/product-h-space.md),
which is [impossible on the sphere](../sphere/h-space.md).
The [cardinality of the first factor](../large-circle-power/cardinality-at-most-2-to-c.md)
exceeds the [bound for separable Hausdorff spaces](../../theorems/separable-t2-implies-cardinality-at-most-2-to-c.md),
so countable dense homogeneity [holds vacuously](../../theorems/not-separable-implies-countable-dense-homogeneous.md).
