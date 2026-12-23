---
name: "Layered topology over a dense subspace of the absolute of the Cantor set, with the order given by a bottom element with two binary trees above it times the Cantor set"
construction:
  operator: product
  args: [layered-separated-separable-rooted-trees, cantor-set]
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: "TopologyByExample.Layered (TopologyByExample.LayerBases.SmallBase.layer TopologyByExample.LayerBases.CantorAbsolute (TopologyByExample.Hanging TopologyByExample.Fork TopologyByExample.BinaryTree)) × (ℕ → Bool)"
  module: TopologyByExample.Spaces.CantorSet
forms:
  subject: "the product of the layered topology over a dense subspace of the absolute of the Cantor set, with the order given by a bottom element with two binary trees above it and the Cantor set"
---
## Definition

Let $X$ be the [layered topology over a dense subspace of the absolute of the Cantor set, with the order given by a bottom element with two binary trees above it](../layered-separated-separable-rooted-trees/index.md), and let $Y$ be the [Cantor set](../cantor-set/index.md). The space is the [product](../../operators/product.md) $X\times Y$.

## Description

The space $X$ is [countably compact](../../families/layered-topologies/values/countably-compact.md) and $Y$ is [compact](../../theorems/countable-power-compact.md), so the product is [countably compact](../../theorems/product-countably-compact-compact-factor.md). It is neither [metacompact](../../theorems/product-metacompact-first-factor.md) nor [regular](../../theorems/product-regular.md), since $X$ is neither [metacompact](../../families/layered-topologies/values/metacompact.md) nor [regular](../../families/layered-topologies/values/regular.md). It is [not countably tight](../../theorems/product-countable-tightness-factors.md), since [$X$ is not](../../families/layered-topologies/values/countable-tightness.md). The space $X$ is [a countable union of nowhere dense sets](../../families/layered-topologies/values/meagre.md), and so is [the product](../../theorems/product-second-category-factors.md).

Compact subsets of $X$ are [finite](../../families/layered-topologies/values/anticompact.md). The product, in contrast, contains copies of the Cantor set and is [not anticompact](../../theorems/product-anticompact.md).
