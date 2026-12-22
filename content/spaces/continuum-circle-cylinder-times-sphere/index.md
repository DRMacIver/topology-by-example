---
name: Cylinder over the continuum power of the circle times the sphere
construction:
  operator: product
  args: [continuum-circle-cylinder, sphere]
lean:
  type: TopologyByExample.CirclePowerCylinder.Space unitInterval × TopologyByExample.SpherePowerProducts.S
  module: TopologyByExample.Spaces.SpherePowerProducts
forms:
  subject: the cylinder over the continuum power of the circle times the sphere
---
## Definition

Take the product of the [cylinder over the continuum power of the circle](../continuum-circle-cylinder/index.md)
with the [two-sphere](../sphere/index.md).

## Description

This [locally compact](../../theorems/product-locally-compact.md),
[connected](../../theorems/product-connected.md) space is
[strongly locally homogeneous](strongly-locally-homogeneous.md).
It has [no cut points](../../theorems/product-has-cut-point-subsingleton-factor.md),
so it is [strongly 2-homogeneous](../../theorems/connected-t1-slh-not-cut-point-space-implies-strongly-2-homogeneous.md).
It [fails countable dense homogeneity](countable-dense-homogeneous.md),
and projection onto the [real line](../real-line/compact.md) rules out compactness.

It admits no [topological group structure](../../theorems/admits-group-implies-h-space.md).
An H-space structure on the product would
[give one on each factor](../../theorems/product-h-space.md),
which is [impossible on the sphere](../sphere/h-space.md).
