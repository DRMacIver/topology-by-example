---
name: "Layered topology over a dense subspace of the absolute of the Cantor set, with the order given by a bottom element with two binary trees above it times the Cantor cube of weight $2^{\\mathfrak{c}}$"
construction:
  operator: product
  args: [layered-separated-separable-rooted-trees, cantor-cube-two-to-c]
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: "TopologyByExample.Layered (TopologyByExample.LayerBases.SmallBase.layer TopologyByExample.LayerBases.CantorAbsolute (TopologyByExample.Hanging TopologyByExample.Fork TopologyByExample.BinaryTree)) × TopologyByExample.CantorCubeTwoToC.Space"
  module: TopologyByExample.Spaces.CompactHausdorffHighWeightSpaces
forms:
  subject: "the product of the layered topology over a dense subspace of the absolute of the Cantor set, with the order given by a bottom element with two binary trees above it and the Cantor cube of weight $2^{\\mathfrak{c}}$"
---
## Definition

Let $X$ be the [layered topology over a dense subspace of the absolute of the Cantor set, with the order given by a bottom element with two binary trees above it](../layered-separated-separable-rooted-trees/index.md), and let $Y$ be the [Cantor cube of weight $2^{\mathfrak{c}}$](../cantor-cube-two-to-c/index.md). The space is the [product](../../operators/product.md) $X\times Y$.

## Description

The space $X$ is [countably compact](../../families/layered-topologies/values/countably-compact.md) and $Y$ is [compact](../../theorems/dyadic-implies-compact.md), so the product is [countably compact](../../theorems/product-countably-compact-compact-factor.md). It is neither [metacompact](../../theorems/product-metacompact-first-factor.md) nor [regular](../../theorems/product-regular.md), since $X$ is neither [metacompact](../../families/layered-topologies/values/metacompact.md) nor [regular](../../families/layered-topologies/values/regular.md). Both factors are totally separated, [$X$](../../families/layered-topologies/values/totally-separated.md) as well as [$Y$](../../theorems/zero-dimensional-t0-implies-totally-separated.md), and so is [the product](../../theorems/product-totally-separated.md).

The product satisfies the [countable chain condition](../../theorems/product-countable-chain-condition-separable.md), since $X$ is [separable](../../families/layered-topologies/values/separable.md) and $Y$ [satisfies the condition](../../theorems/dyadic-implies-ccc.md). It is [not separable](../../theorems/product-separable-second-factor.md), since $Y$ is not: [separable regular spaces have weight at most $\mathfrak c$](../../theorems/separable-regular-implies-weight-at-most-c.md), but [$Y$ does not](../cantor-cube-two-to-c/weight-at-most-c.md). The space $X$ is [a countable union of nowhere dense sets](../../families/layered-topologies/values/meagre.md), and so is [the product](../../theorems/product-second-category-factors.md).
