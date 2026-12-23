---
name: "Cantor set stratified by finite partial functions times Franklin's compactum"
construction:
  operator: product
  args: [cantor-set-partial-function-strata, franklin-compact]
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: "TopologyByExample.CohenCantor.Space × TopologyByExample.FranklinCompact.Space"
  module: TopologyByExample.Spaces.MixedOperatorSpaces
forms:
  subject: "the product of the Cantor set stratified by finite partial functions and Franklin's compactum"
---
## Definition

Let $X$ be the [Cantor set stratified by finite partial functions](../cantor-set-partial-function-strata/index.md), and let $Y$ be [Franklin's compactum](../franklin-compact/index.md). The space is the [product](../../operators/product.md) $X\times Y$.

## Description

The product is [totally separated](../../theorems/product-totally-separated.md) and [semiregular](../../theorems/product-semiregular.md): $X$ is [totally separated](../cantor-set-partial-function-strata/totally-separated.md) and [semiregular](../cantor-set-partial-function-strata/semiregular.md), and $Y$ is compact, [Hausdorff](../franklin-compact/t2.md) and [scattered](../franklin-compact/scattered.md), hence [zero-dimensional](../../theorems/paracompact-t2-scattered-implies-zero-dimensional.md), [totally separated](../../theorems/zero-dimensional-t0-implies-totally-separated.md) and [semiregular](../../theorems/regular-implies-semiregular.md). It is [not regular](../../theorems/product-regular.md), since [$X$ is not](../cantor-set-partial-function-strata/regular.md).

The space $Y$ is [compact](../franklin-compact/compact.md), and $X$ is [metacompact](../cantor-set-partial-function-strata/metacompact.md) and [pseudocompact](../cantor-set-partial-function-strata/pseudocompact.md) but [not Lindelöf](../cantor-set-partial-function-strata/lindelof.md). So the product is [metacompact](../../theorems/product-metacompact-compact-factor.md) and [pseudocompact](../../theorems/product-pseudocompact-compact-factor.md) but [not Lindelöf](../../theorems/product-lindelof-first-factor.md). It is [a countable union of nowhere dense sets](../../theorems/product-second-category-factors.md), since [$X$ is](../cantor-set-partial-function-strata/second-category.md).

The product is [not separable](../../theorems/product-separable-first-factor.md), since [$X$ is not](../cantor-set-partial-function-strata/separable.md). It satisfies the [countable chain condition](../../theorems/product-countable-chain-condition-separable.md), because [$X$ does](../cantor-set-partial-function-strata/countable-chain-condition.md) and $Y$ is [separable](../franklin-compact/separable.md). It is [sequential](../../theorems/product-sequential-locally-compact-t2.md), because $X$ is [first countable](../cantor-set-partial-function-strata/first-countable.md) and $Y$ is [sequential](../franklin-compact/sequential.md), compact and Hausdorff. It is not Fréchet–Urysohn, because this property passes to subspaces and [$Y$ is not](../franklin-compact/frechet-urysohn.md).
