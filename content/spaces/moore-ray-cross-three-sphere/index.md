---
name: Product of the Moore ray and the three-sphere
construction:
  operator: product
  args: [moore-ray, three-sphere]
lean:
  type: TopologyByExample.AttachedRay.ray TopologyByExample.AttachedRay.moore × TopologyByExample.ThreeSphere
  module: TopologyByExample.Spaces.AttachedRays
forms:
  subject: the product of the Moore ray and the three-sphere
---
## Definition

Let $X$ be the [Moore ray](../moore-ray/index.md).
Take $Y=X\times S^3$ with the product topology, where $S^3$ is the
[three-sphere](../three-sphere/index.md).

## Description

The product has [Euler characteristic zero](euler-characteristic-zero.md).
Its [integral homology is not finitely generated](../../theorems/product-finitely-generated-homology-reflects.md),
since the Moore ray is a retract. Both factors are simply connected,
so [the product is simply connected](../../theorems/product-simply-connected.md).
