---
name: Product of the coherent sheet and the rationals
construction:
  operator: product
  args: [coherent-sheet, rationals]
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: "TopologyByExample.CoherentSheet × ℚ"
  module: TopologyByExample.Spaces.CoherentSheetGraphs
forms:
  subject: the product of the coherent sheet and the rationals
---
## Definition

Let $X$ be the [coherent sheet](../coherent-sheet/index.md). The space is $X\times\mathbb Q$ with the [product topology](../../operators/product.md), where $\mathbb Q$ is the space of [rational numbers](../rationals/index.md).

## Description

The space $X$ is [countably compact](../coherent-sheet/countably-compact.md), and $\mathbb Q$ is [metrizable](../rationals/metrizable.md). So the product is [countably paracompact](../../theorems/countably-compact-times-first-countable-paracompact.md). It is [Fréchet–Urysohn](../../theorems/product-frechet-urysohn-strong-fan-tightness-first-countable.md), since $X$ is a [Fréchet–Urysohn space](../coherent-sheet/frechet-urysohn.md) with [countable strong fan tightness](../coherent-sheet/countable-strong-fan-tightness.md) and $\mathbb Q$ is first countable.

The product is [totally separated](../../theorems/product-totally-separated.md), since $X$ is [totally separated](../coherent-sheet/totally-separated.md) and $\mathbb Q$ is zero-dimensional and Hausdorff. It is [not semiregular](../../theorems/product-semiregular.md), since $X$ is [not semiregular](../coherent-sheet/semiregular.md), and it is [not first countable](../../theorems/product-first-countable-first-factor.md), since $X$ is [not first countable](../coherent-sheet/first-countable.md). It does [not satisfy the countable chain condition](../../theorems/product-countable-chain-condition-first-factor.md), since [$X$ does not satisfy it](../coherent-sheet/countable-chain-condition.md).

The countable space $\mathbb Q$ [has no isolated points](../rationals/has-isolated-point.md), and so it is [meagre in itself](../../theorems/countable-t1-second-category-implies-isolated-point.md). Hence the product is [meagre in itself](../../theorems/product-second-category-factors.md).
