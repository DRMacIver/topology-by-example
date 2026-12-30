---
name: Product of the three-sphere and the long ray
construction:
  operator: product
  args: [three-sphere, long-ray]
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: "TopologyByExample.ThreeSphere × TopologyByExample.LongRay"
  module: TopologyByExample.Spaces.LongRaySphere
forms:
  subject: the product of the three-sphere and the long ray
---
## Definition

Take the [product](../../operators/product.md) $S^3\times L$ of the
[three-sphere](../three-sphere/index.md) and the [long ray](../long-ray/index.md).

## Description

The [three-sphere](../three-sphere/simply-connected.md) and the
[long ray](../long-ray/simply-connected.md) are simply connected, hence
so is their [product](../../theorems/product-simply-connected.md). The
product is [locally a Euclidean half-space](locally-n-euclidean-half-space.md)
of [dimension four](results/charts.md).

The projection to the sphere induces isomorphisms on
[integral](../../theorems/long-ray-product-integral-homology.md) and
[rational](../../theorems/long-ray-product-rational-homology.md)
homology in all degrees. In particular the product has the same
[Euler characteristic zero](../three-sphere/euler-characteristic-zero.md)
as the sphere. Yet the projection has
[no homotopy left inverse](../../theorems/long-ray-projection-no-homotopy-inverse.md).

The product is [countably compact](../../theorems/product-countably-compact-compact-factor.md).
It cannot be compact since it projects onto the
[noncompact long ray](../long-ray/compact.md). These two facts
[rule out the van Douwen D property](../../theorems/van-douwen-d-space-limit-point-compact-implies-compact.md).
