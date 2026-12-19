---
name: Cylinder over the circle power indexed by the subsets of the real line
construction:
  operator: product
  args: [large-circle-power, real-line]
lean:
  type: TopologyByExample.CirclePowerCylinder.Space (Set ℝ)
  module: TopologyByExample.Spaces.CirclePowerCylinder
forms:
  subject: the cylinder over the circle power indexed by the subsets of the real line
---
## Definition

Take the product of the
[circle power indexed by the subsets of the real line](../large-circle-power/index.md)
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

The cylinder [fails first countability](first-countable.md). Its horizontal
sections have [cardinality greater than $2^{\mathfrak c}$](../large-circle-power/cardinality-at-most-2-to-c.md),
so the [Hausdorff separability bound](../../theorems/separable-t2-implies-cardinality-at-most-2-to-c.md)
precludes any countable dense set. Countable dense homogeneity therefore
[holds vacuously](../../theorems/not-separable-implies-countable-dense-homogeneous.md).
