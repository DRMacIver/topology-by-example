---
name: Continuum power of the real line times the sphere
construction:
  operator: product
  args: [reals-continuum-power, sphere]
lean:
  type: (unitInterval → ℝ) × TopologyByExample.SpherePowerProducts.S
  module: TopologyByExample.Spaces.SpherePowerProducts
forms:
  subject: the continuum power of the real line times the sphere
---
## Definition

Take the product of the [continuum power of the real line](../reals-continuum-power/index.md)
with the [two-sphere](../sphere/index.md).

## Description

The product is [strongly locally homogeneous](../../theorems/product-real-vector-locally-euclidean-slh.md)
but [fails countable dense homogeneity](countable-dense-homogeneous.md).
Its homeomorphism group is not topological in the compact-open topology,
since this would [pass to the first factor](../../theorems/product-compact-open-homeo-group-first-factor.md),
where it [fails](../reals-continuum-power/compact-open-homeo-group.md).

It admits no [topological group structure](../../theorems/admits-group-implies-h-space.md).
An H-space structure on the product would
[give one on each factor](../../theorems/product-h-space.md),
which is [impossible on the sphere](../sphere/h-space.md).
