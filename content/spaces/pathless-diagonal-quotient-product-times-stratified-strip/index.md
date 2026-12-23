---
name: "Product of the pathless circle limit, its diagonal quotient and the stratified product of the Cantor set and an interval"
construction:
  operator: product
  args: [pathless-diagonal-quotient-product, stratified-strip]
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: "TopologyByExample.PathlessQuotient.Space × TopologyByExample.StratifiedStrip.Space"
  module: TopologyByExample.Spaces.MixedOperatorSpaces
forms:
  subject: "the product of the pathless circle limit, its diagonal quotient and the stratified product of the Cantor set and an interval"
---
## Definition

Let $X$ be the [product of the pathless circle limit and its diagonal quotient](../pathless-diagonal-quotient-product/index.md), and let $Y$ be the [stratified product of the Cantor set and an interval](../stratified-strip/index.md). The space is the [product](../../operators/product.md) $X\times Y$.

## Description

The space $X$ is [compact](../pathless-diagonal-quotient-product/compact.md) and [Hausdorff](../pathless-diagonal-quotient-product/t2.md), so it is completely regular, and hence [functionally Hausdorff](../../theorems/completely-regular-t0-implies-functionally-hausdorff.md) and [semiregular](../../theorems/regular-implies-semiregular.md). The space $Y$ is [functionally Hausdorff](../stratified-strip/functionally-hausdorff.md) and [semiregular](../stratified-strip/semiregular.md) but not regular. Indeed, [regular Lindelöf spaces are normal](../../theorems/regular-lindelof-implies-normal.md), and [completely regular pseudocompact metacompact spaces are compact](../../theorems/completely-regular-pseudocompact-metacompact-implies-compact.md), whereas $Y$ is second countable, pseudocompact and metacompact but not compact, as stated below. So the product is [functionally Hausdorff](../../theorems/product-functionally-hausdorff.md) and [semiregular](../../theorems/product-semiregular.md) but [not regular](../../theorems/product-regular.md).

The space $Y$ is [second countable](../stratified-strip/second-countable.md), hence [Lindelöf](../../theorems/second-countable-implies-lindelof.md), and it is [metacompact](../stratified-strip/metacompact.md). As $X$ is compact, the product is [Lindelöf](../../theorems/product-lindelof-compact-factor.md) and [metacompact](../../theorems/product-metacompact-compact-factor.md). As $X$ is compact and $Y$ is [pseudocompact](../stratified-strip/pseudocompact.md), the product is [pseudocompact](../../theorems/product-pseudocompact-compact-factor.md). It is [not σ-compact](../../theorems/product-sigma-compact.md) and [a countable union of nowhere dense sets](../../theorems/product-second-category-factors.md), since $Y$ is [not σ-compact](../stratified-strip/sigma-compact.md) and [a countable union of nowhere dense sets](../stratified-strip/second-category.md).

The product is [Fréchet–Urysohn](../../theorems/product-frechet-urysohn-countably-compact-first-countable.md) but [not first countable](../../theorems/product-first-countable-first-factor.md): the compact space $X$ is [Fréchet–Urysohn](../pathless-diagonal-quotient-product/frechet-urysohn.md) but [not first countable](../pathless-diagonal-quotient-product/first-countable.md), and $Y$ is [first countable](../../theorems/second-countable-implies-first-countable.md). It is [separable](../../theorems/product-separable.md), because [$X$](../pathless-diagonal-quotient-product/separable.md) and [$Y$](../../theorems/second-countable-implies-separable.md) are.

The space $X$ is [connected](../pathless-diagonal-quotient-product/connected.md), but $Y$ is [totally disconnected](../stratified-strip/totally-disconnected.md). So the product is neither [connected](../../theorems/product-connected.md) nor [totally disconnected](../../theorems/product-totally-disconnected.md). Every path [in $X$](../pathless-diagonal-quotient-product/totally-path-disconnected.md) and [in $Y$](../../theorems/totally-disconnected-implies-totally-path-disconnected.md) is constant, and so is every path [in the product](../../theorems/product-totally-path-disconnected.md). In the product [no countable set has a totally disconnected complement](../../theorems/product-has-countable-dispersion-set-factors.md), since this is so in $X$: a [compact connected Hausdorff space with such a countable set is second countable](../../theorems/locally-compact-sigma-compact-connected-t2-countable-dispersion-implies-second-countable.md), but $X$ is not even first countable.
