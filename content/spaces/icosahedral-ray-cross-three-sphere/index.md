---
name: Product of the icosahedral ray and the three-sphere
construction:
  operator: product
  args: [icosahedral-ray, three-sphere]
lean:
  type: TopologyByExample.AttachedRay.ray TopologyByExample.AttachedRay.icosahedral × TopologyByExample.ThreeSphere
  module: TopologyByExample.Spaces.AttachedRays
forms:
  subject: the product of the icosahedral ray and the three-sphere
---
## Definition

Let $X$ be the [icosahedral ray](../icosahedral-ray/index.md).
Take $Y=X\times S^3$ with the product topology, where $S^3$ is the
[three-sphere](../three-sphere/index.md).

## Description

The [integral homology](results/homology.md) is that of $S^3$.
In particular the [first homology vanishes](trivial-first-homology.md)
and [total homology is finitely generated](finitely-generated-homology.md).
The fundamental group is [not finitely generated](../../theorems/product-finitely-generated-fundamental-group.md),
since projection onto the ray induces a surjection on fundamental groups.
