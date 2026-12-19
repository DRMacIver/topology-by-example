---
name: Product of the mixed icosahedral and Moore ray and the three-sphere
construction:
  operator: product
  args: [mixed-complex-ray, three-sphere]
lean:
  type: TopologyByExample.AttachedRay.ray TopologyByExample.AttachedRay.mixed × TopologyByExample.ThreeSphere
  module: TopologyByExample.Spaces.AttachedRays
forms:
  subject: the product of the mixed icosahedral and Moore ray and the three-sphere
---
## Definition

Let $X$ be the [mixed icosahedral and Moore ray](../mixed-complex-ray/index.md).
Take $Y=X\times S^3$ with the product topology, where $S^3$ is the
[three-sphere](../three-sphere/index.md).

## Description

The product has [Euler characteristic zero](euler-characteristic-zero.md)
and [trivial first homology](trivial-first-homology.md).
Neither the [fundamental group](../../theorems/product-finitely-generated-fundamental-group.md)
nor [total integral homology](../../theorems/product-finitely-generated-homology-reflects.md)
is finitely generated, since projection onto the ray has a section.
