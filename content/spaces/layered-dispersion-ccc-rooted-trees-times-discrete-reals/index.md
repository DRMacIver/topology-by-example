---
name: "Layered topology over a dense graph with a dispersion point over the Stone space of the Lebesgue measure algebra, with the order given by a bottom element with two binary trees above it times the discrete space $\\mathbb{R}$"
construction:
  operator: product
  args: [layered-dispersion-ccc-rooted-trees, discrete-reals]
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: "TopologyByExample.Layered (TopologyByExample.LayerBases.Fan.layer TopologyByExample.MeasureAlgebraStoneSpace.Space false (TopologyByExample.Hanging TopologyByExample.Fork TopologyByExample.BinaryTree)) × WithDiscreteTopology ℝ"
  module: TopologyByExample.Spaces.DiscreteReals
forms:
  subject: "the product of the layered topology over a dense graph with a dispersion point over the Stone space of the Lebesgue measure algebra, with the order given by a bottom element with two binary trees above it and the discrete space $\\mathbb{R}$"
---
## Definition

Let $X$ be the [layered topology over a dense graph with a dispersion point over the Stone space of the Lebesgue measure algebra, with the order given by a bottom element with two binary trees above it](../layered-dispersion-ccc-rooted-trees/index.md), and let $Y$ be the [discrete space $\mathbb{R}$](../discrete-reals/index.md). The space is the [product](../../operators/product.md) $X\times Y$.

## Description

The product is the disjoint sum of $\mathfrak c$ copies of $X$. The space $X$ satisfies the [countable chain condition](../../families/layered-topologies/values/countable-chain-condition.md), but with uncountably many summands the product [does not](../../theorems/product-countable-chain-condition-second-factor.md). It is [not connected](../../theorems/product-connected.md). It has [cardinality $\mathfrak c$](../../theorems/product-cardinality-c.md), since [$X$ does](../../families/layered-topologies/values/cardinality-c.md).

The space $X$ is [countably compact](../../families/layered-topologies/values/countably-compact.md) and hence [countably paracompact](../../theorems/countably-compact-implies-countably-paracompact.md), but it is neither [metacompact](../../families/layered-topologies/values/metacompact.md) nor [regular](../../families/layered-topologies/values/regular.md), and the same holds for the product: it is [countably paracompact](../../theorems/product-with-discrete-second-factor-countably-paracompact.md) but neither [metacompact](../../theorems/product-metacompact-first-factor.md) nor [regular](../../theorems/product-regular.md). It is [not countably tight](../../theorems/product-countable-tightness-factors.md), since [$X$ is not](../../families/layered-topologies/values/countable-tightness.md). The space $X$ is [a countable union of nowhere dense sets](../../families/layered-topologies/values/meagre.md), and so is [the product](../../theorems/product-second-category-factors.md).
