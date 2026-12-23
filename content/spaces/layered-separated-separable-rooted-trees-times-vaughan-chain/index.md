---
name: "Layered topology over a dense subspace of the absolute of the Cantor set, with the order given by a bottom element with two binary trees above it times the Jones chain of Vaughan's space"
construction:
  operator: product
  args: [layered-separated-separable-rooted-trees, vaughan-chain]
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: "TopologyByExample.Layered (TopologyByExample.LayerBases.SmallBase.layer TopologyByExample.LayerBases.CantorAbsolute (TopologyByExample.Hanging TopologyByExample.Fork TopologyByExample.BinaryTree)) × TopologyByExample.VaughanChain"
  module: TopologyByExample.Spaces.CountablyCompactChains
forms:
  subject: "the product of the layered topology over a dense subspace of the absolute of the Cantor set, with the order given by a bottom element with two binary trees above it and the Jones chain of Vaughan's space"
---
## Definition

Let $X$ be the [layered topology over a dense subspace of the absolute of the Cantor set, with the order given by a bottom element with two binary trees above it](../layered-separated-separable-rooted-trees/index.md), and let $Y$ be the [Jones chain of Vaughan's space](../vaughan-chain/index.md). The space is the [product](../../operators/product.md) $X\times Y$.

## Description

The space $X$ is [totally separated](../../families/layered-topologies/values/totally-separated.md) and [functionally Hausdorff](../../families/layered-topologies/values/functionally-hausdorff.md), but the [regular](../vaughan-chain/regular.md) space $Y$ is [not functionally Hausdorff](../vaughan-chain/functionally-hausdorff.md), and so [the product is not](../../theorems/product-functionally-hausdorff.md).

The product is neither [metacompact](../../theorems/product-metacompact-first-factor.md) nor [regular](../../theorems/product-regular.md), since $X$ is neither [metacompact](../../families/layered-topologies/values/metacompact.md) nor [regular](../../families/layered-topologies/values/regular.md). It is [not countably tight](../../theorems/product-countable-tightness-factors.md), since [$X$ is not](../../families/layered-topologies/values/countable-tightness.md). The space $X$ is [a countable union of nowhere dense sets](../../families/layered-topologies/values/meagre.md), and so is [the product](../../theorems/product-second-category-factors.md).
