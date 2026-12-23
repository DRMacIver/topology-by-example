---
name: "Layered topology over a dense graph with a dispersion point over the absolute of the Cantor set, with the order given by a bottom element with two binary trees above it times the large gated continuum"
construction:
  operator: product
  args: [layered-dispersion-separable-power-rooted-trees, large-gated-continuum]
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: "TopologyByExample.Layered (TopologyByExample.LayerBases.Fan.layer TopologyByExample.LayerBases.CantorAbsolute true (TopologyByExample.Hanging TopologyByExample.Fork TopologyByExample.BinaryTree)) × TopologyByExample.GatedBig.Space"
  module: TopologyByExample.Spaces.GatedBig
forms:
  subject: "the product of the layered topology over a dense graph with a dispersion point over the absolute of the Cantor set, with the order given by a bottom element with two binary trees above it and the large gated continuum"
---
## Definition

Let $X$ be the [layered topology over a dense graph with a dispersion point over the absolute of the Cantor set, with the order given by a bottom element with two binary trees above it](../layered-dispersion-separable-power-rooted-trees/index.md), and let $Y$ be the [large gated continuum](../large-gated-continuum/index.md). The space is the [product](../../operators/product.md) $X\times Y$.

## Description

The space $X$ is [countably compact](../../families/layered-topologies/values/countably-compact.md) but neither [metacompact](../../families/layered-topologies/values/metacompact.md) nor [regular](../../families/layered-topologies/values/regular.md), and $Y$ is [compact](../large-gated-continuum/compact.md). So the product is [countably compact](../../theorems/product-countably-compact-compact-factor.md), and it is neither [metacompact](../../theorems/product-metacompact-first-factor.md) nor [regular](../../theorems/product-regular.md). The space $Y$ has [more than $2^{\mathfrak c}$ points](../large-gated-continuum/cardinality-at-most-2-to-c.md), and so has [the product](../../theorems/product-cardinality-at-most-2-to-c.md).

The space $X$ is [a countable union of nowhere dense sets](../../families/layered-topologies/values/meagre.md), and so is [the product](../../theorems/product-second-category-factors.md). The product is [not countably tight](../../theorems/product-countable-tightness-factors.md), since [$X$ is not](../../families/layered-topologies/values/countable-tightness.md). It is [functionally Hausdorff](../../theorems/product-functionally-hausdorff.md), because [$X$ is](../../families/layered-topologies/values/functionally-hausdorff.md) and $Y$ is compact and [Hausdorff](../large-gated-continuum/t2.md), so completely regular and hence [functionally Hausdorff](../../theorems/completely-regular-t0-implies-functionally-hausdorff.md).
