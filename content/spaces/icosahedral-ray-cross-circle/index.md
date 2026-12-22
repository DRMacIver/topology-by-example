---
name: Product of the icosahedral ray and the circle
construction:
  operator: product
  args: [icosahedral-ray, circle]
lean:
  type: TopologyByExample.AttachedRay.ray TopologyByExample.AttachedRay.icosahedral × Circle
  module: TopologyByExample.Spaces.AttachedRays
forms:
  subject: the product of the icosahedral ray and the circle
---
## Definition

Let $X$ be the [icosahedral ray](../icosahedral-ray/index.md).
Take $Y=X\times S^1$ with the product topology, where $S^1$ is the
[circle](../circle/index.md).

## Description

The circle is a retract, so its [nonzero first homology](../circle/trivial-first-homology.md)
[survives in the product](../../theorems/product-trivial-first-homology-reflects.md).
The product has [Euler characteristic zero](euler-characteristic-zero.md)
and [finitely generated total homology](finitely-generated-homology.md),
while its [fundamental group is not finitely generated](../../theorems/product-finitely-generated-fundamental-group.md).
