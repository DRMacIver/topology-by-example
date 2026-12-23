---
name: "Layered topology over a dense graph with a dispersion point over the Stone space of the Lebesgue measure algebra, with the order given by a bottom element with two binary trees above it times the union of lexicographic squares over Franklin's compactum"
construction:
  operator: product
  args: [layered-dispersion-ccc-rooted-trees, franklin-squares]
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: "TopologyByExample.Layered (TopologyByExample.LayerBases.Fan.layer TopologyByExample.MeasureAlgebraStoneSpace.Space false (TopologyByExample.Hanging TopologyByExample.Fork TopologyByExample.BinaryTree)) × ↥TopologyByExample.FranklinSquares.K"
  module: TopologyByExample.Spaces.FranklinSquares
forms:
  subject: "the product of the layered topology over a dense graph with a dispersion point over the Stone space of the Lebesgue measure algebra, with the order given by a bottom element with two binary trees above it and the union of lexicographic squares over Franklin's compactum"
---
## Definition

Let $X$ be the [layered topology over a dense graph with a dispersion point over the Stone space of the Lebesgue measure algebra, with the order given by a bottom element with two binary trees above it](../layered-dispersion-ccc-rooted-trees/index.md), and let $Y$ be the [union of lexicographic squares over Franklin's compactum](../franklin-squares/index.md). The space is the [product](../../operators/product.md) $X\times Y$.

## Description

The space $X$ is [countably compact](../../families/layered-topologies/values/countably-compact.md) and $Y$ is [compact](../franklin-squares/compact.md), so the product is [countably compact](../../theorems/product-countably-compact-compact-factor.md). It is neither [metacompact](../../theorems/product-metacompact-first-factor.md) nor [regular](../../theorems/product-regular.md), since $X$ is neither [metacompact](../../families/layered-topologies/values/metacompact.md) nor [regular](../../families/layered-topologies/values/regular.md). It is [functionally Hausdorff](../../theorems/product-functionally-hausdorff.md), because [$X$ is](../../families/layered-topologies/values/functionally-hausdorff.md) and $Y$ is compact and [Hausdorff](../franklin-squares/t2.md), so completely regular and hence [functionally Hausdorff](../../theorems/completely-regular-t0-implies-functionally-hausdorff.md).

The product does [not satisfy the countable chain condition](../../theorems/product-countable-chain-condition-second-factor.md), since [$Y$ does not satisfy it](../franklin-squares/countable-chain-condition.md). It is [not countably tight](../../theorems/product-countable-tightness-factors.md), since [$X$ is not](../../families/layered-topologies/values/countable-tightness.md). The space $X$ is [a countable union of nowhere dense sets](../../families/layered-topologies/values/meagre.md), and so is [the product](../../theorems/product-second-category-factors.md).
