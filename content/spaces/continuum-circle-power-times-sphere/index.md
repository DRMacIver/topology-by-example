---
name: Continuum power of the circle times the sphere
construction:
  operator: product
  args: [continuum-circle-power, sphere]
lean:
  type: (unitInterval → Circle) × TopologyByExample.SpherePowerProducts.S
  module: TopologyByExample.Spaces.SpherePowerProducts
forms:
  subject: the continuum power of the circle times the sphere
---
## Definition

Take the product of the [continuum power of the circle](../continuum-circle-power/index.md)
with the [two-sphere](../sphere/index.md).

## Description

This [compact](../../theorems/product-compact.md),
[connected](../../theorems/product-connected.md) space is
[strongly locally homogeneous](strongly-locally-homogeneous.md).
It has [no cut points](../../theorems/product-has-cut-point-subsingleton-factor.md),
so it is [strongly 2-homogeneous](../../theorems/connected-t1-slh-not-cut-point-space-implies-strongly-2-homogeneous.md).
Yet it [fails countable dense homogeneity](countable-dense-homogeneous.md).

It admits no [topological group structure](../../theorems/admits-group-implies-h-space.md).
An H-space structure on the product would
[give one on each factor](../../theorems/product-h-space.md),
which is [impossible on the sphere](../sphere/h-space.md).
