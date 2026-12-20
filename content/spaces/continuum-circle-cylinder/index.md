---
name: Cylinder over the continuum power of the circle
construction:
  operator: product
  args: [continuum-circle-power, real-line]
lean:
  type: TopologyByExample.CirclePowerCylinder.Space unitInterval
  module: TopologyByExample.Spaces.CirclePowerCylinder
forms:
  subject: the cylinder over the continuum power of the circle
---
## Definition

Take the product of the [continuum power of the circle](../continuum-circle-power/index.md)
with the [real line](../real-line/index.md).

## Description

The cylinder is a [topological group](../../theorems/product-admits-topological-group-structure.md),
[locally compact](../../theorems/product-locally-compact.md) and
[connected](../../theorems/product-connected.md). Its projection onto
the [real line](../real-line/compact.md) rules out compactness.
It is [strongly locally homogeneous](strongly-locally-homogeneous.md)
and has [no cut points](../../theorems/product-has-cut-point-subsingleton-factor.md),
so it is [strongly 2-homogeneous](../../theorems/connected-t1-slh-not-cut-point-space-implies-strongly-2-homogeneous.md).
It is also [locally connected](../../theorems/regular-strongly-locally-homogeneous-open-components-implies-locally-connected.md),
so the [compact-open topology makes its homeomorphism group topological](../../theorems/locally-compact-locally-connected-t2-implies-compact-open-homeo-group.md).

The cylinder [fails first countability](first-countable.md). It has
[countable dense sets that no homeomorphism interchanges](countable-dense-homogeneous.md).
