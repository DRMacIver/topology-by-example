---
name: "Space of two convex hulls of the Franklin–Rajagopalan space glued along the indices, times the comb of rational grids"
construction:
  operator: product
  args: [doubled-tower-hull, grid-comb]
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: "TopologyByExample.DoubledTowerHull × TopologyByExample.GridAttachment.Comb"
  module: TopologyByExample.Spaces.GridAttachment
forms:
  subject: "the product of the space of two convex hulls of the Franklin–Rajagopalan space glued along the indices and the comb of rational grids"
---
## Definition

Let $X$ be the [space of two convex hulls of the Franklin–Rajagopalan space glued along the indices](../doubled-tower-hull/index.md), and let $Y$ be the [comb of rational grids](../grid-comb/index.md). The space is the [product](../../operators/product.md) $X\times Y$.

## Description

The space $X$ is [Hausdorff](../doubled-tower-hull/t2.md) and [semiregular](../doubled-tower-hull/semiregular.md), but [not Urysohn](../doubled-tower-hull/urysohn.md): each of the two hulls has its own copy of the origin, and these two points do not have disjoint closed neighbourhoods. The space $Y$ is [T₁](../grid-comb/t1.md) and [regular](../grid-comb/regular.md), hence Hausdorff and [semiregular](../../theorems/regular-implies-semiregular.md). So the product is [Hausdorff](../../theorems/product-t2.md) and [semiregular](../../theorems/product-semiregular.md), but [not Urysohn](../../theorems/product-urysohn.md).

The space $X$ is [path connected](../doubled-tower-hull/path-connected.md) and [locally path connected](../doubled-tower-hull/locally-path-connected.md). The space $Y$ is [connected](../grid-comb/connected.md) and [locally path connected](../grid-comb/locally-path-connected.md), hence [path connected](../../theorems/connected-locally-path-connected-implies-path-connected.md). So the product is [path connected](../../theorems/product-path-connected.md) and [locally path connected](../../theorems/product-locally-path-connected.md). It is [a countable union of nowhere dense sets](../../theorems/product-second-category-factors.md), because [$Y$ is](../grid-comb/second-category.md).

The space $X$ is [separable](../doubled-tower-hull/separable.md), but it [does not have countable tightness](../doubled-tower-hull/countable-tightness.md). The comb $Y$ is separable, because [locally connected spaces with a countable dispersion set and the countable chain condition are separable](../../theorems/locally-connected-dispersion-ccc-implies-separable.md): it is locally path connected and hence [locally connected](../../theorems/locally-path-connected-implies-locally-connected.md), it has [a countable dispersion set](../grid-comb/has-countable-dispersion-set.md), and it is [hereditarily Lindelöf](../grid-comb/hereditarily-lindelof.md), hence satisfies [the countable chain condition](../../theorems/hereditarily-lindelof-implies-countable-chain-condition.md). So the product is [separable](../../theorems/product-separable.md), but it [does not have countable tightness](../../theorems/product-countable-tightness-factors.md).
