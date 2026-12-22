---
name: "Comb of rational grids times the Jones chain of the product of a dense convex set with the continuum cube"
construction:
  operator: product
  args: [cube-chain, grid-comb]
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: "TopologyByExample.CubeChain × TopologyByExample.GridAttachment.Comb"
  module: TopologyByExample.Spaces.GridAttachment
forms:
  subject: "the product of the comb of rational grids and the Jones chain of the product of a dense convex set with the continuum cube"
---
## Definition

Let $X$ be the [Jones chain of the product of a dense convex set with the continuum cube](../cube-chain/index.md), and let $Y$ be the [comb of rational grids](../grid-comb/index.md). The space is the [product](../../operators/product.md) $X\times Y$.

## Description

The space $X$ is [regular](../cube-chain/regular.md) but [not functionally Hausdorff](../cube-chain/functionally-hausdorff.md): every continuous real function on it takes the same value at the two ends of the chain. Since $Y$ is [regular](../grid-comb/regular.md), the product is [regular](../../theorems/product-regular.md) but [not functionally Hausdorff](../../theorems/product-functionally-hausdorff.md).

The space $X$ is [path connected](../cube-chain/path-connected.md) and [locally path connected](../cube-chain/locally-path-connected.md). The space $Y$ is [connected](../grid-comb/connected.md) and [locally path connected](../grid-comb/locally-path-connected.md), hence [path connected](../../theorems/connected-locally-path-connected-implies-path-connected.md). So the product is [path connected](../../theorems/product-path-connected.md) and [locally path connected](../../theorems/product-locally-path-connected.md). It is [a countable union of nowhere dense sets](../../theorems/product-second-category-factors.md), because [$Y$ is](../grid-comb/second-category.md).

The space $X$ is [separable](../cube-chain/separable.md). The comb $Y$ is separable, because [locally connected spaces with a countable dispersion set and the countable chain condition are separable](../../theorems/locally-connected-dispersion-ccc-implies-separable.md): it is locally path connected and hence [locally connected](../../theorems/locally-path-connected-implies-locally-connected.md), it has [a countable dispersion set](../grid-comb/has-countable-dispersion-set.md), and it is [hereditarily Lindelöf](../grid-comb/hereditarily-lindelof.md), hence satisfies [the countable chain condition](../../theorems/hereditarily-lindelof-implies-countable-chain-condition.md). So the product is [separable](../../theorems/product-separable.md). But $X$ contains [a copy of $\beta\mathbb N$](../cube-chain/contains-beta-nat.md). Hence it [does not have countable tightness](../../theorems/contains-beta-nat-implies-not-countable-tightness.md) and has [more than $\mathfrak c$ points](../../theorems/contains-beta-nat-implies-not-cardinality-at-most-c.md). So the product [does not have countable tightness](../../theorems/product-countable-tightness-factors.md) and has [more than $\mathfrak c$ points](../../theorems/product-cardinality-at-most-c.md).
