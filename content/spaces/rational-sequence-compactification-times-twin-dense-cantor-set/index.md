---
name: "One-point compactification of the rational sequence topology times the Cantor set with two dense sets declared open"
construction:
  operator: product
  args: [rational-sequence-compactification, twin-dense-cantor-set]
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: "OnePoint TopologyByExample.RationalSequence × TopologyByExample.TwinCantor.Space"
  module: TopologyByExample.Spaces.MixedOperatorSpaces
forms:
  subject: "the product of the one-point compactification of the rational sequence topology and the Cantor set with two dense sets declared open"
---
## Definition

Let $X$ be the [one-point compactification of the rational sequence topology](../rational-sequence-compactification/index.md), and let $Y$ be the [Cantor set with two dense sets declared open](../twin-dense-cantor-set/index.md). The space is the [product](../../operators/product.md) $X\times Y$.

## Description

The space $X$ is the one-point compactification of a zero-dimensional, weakly locally compact Hausdorff space. So it is [zero-dimensional](../../theorems/one-point-compactification-zero-dimensional-weakly-locally-compact.md) and [Hausdorff](../../theorems/one-point-compactification-t2.md). The product is [totally separated](../../theorems/product-totally-separated.md), because [$X$](../../theorems/zero-dimensional-t0-implies-totally-separated.md) and [$Y$](../twin-dense-cantor-set/totally-separated.md) are. It is [semiregular](../../theorems/product-semiregular.md), because [$X$](../../theorems/regular-implies-semiregular.md) and [$Y$](../twin-dense-cantor-set/semiregular.md) are, but it is [not regular](../../theorems/product-regular.md), since [$Y$ is not](../twin-dense-cantor-set/regular.md).

The space $X$ is [compact](../../theorems/one-point-compactification-compact.md), and $Y$ is [second countable](../twin-dense-cantor-set/second-countable.md), hence [Lindelöf](../../theorems/second-countable-implies-lindelof.md), and [metacompact](../twin-dense-cantor-set/metacompact.md). So the product is [Lindelöf](../../theorems/product-lindelof-compact-factor.md) and [metacompact](../../theorems/product-metacompact-compact-factor.md). As $X$ is compact and $Y$ is [pseudocompact](../twin-dense-cantor-set/pseudocompact.md), the product is [pseudocompact](../../theorems/product-pseudocompact-compact-factor.md). It is [not σ-compact](../../theorems/product-sigma-compact.md) and [a countable union of nowhere dense sets](../../theorems/product-second-category-factors.md), since $Y$ is [not σ-compact](../twin-dense-cantor-set/sigma-compact.md) and [a countable union of nowhere dense sets](../twin-dense-cantor-set/second-category.md).

The product is [Fréchet–Urysohn](../../theorems/product-frechet-urysohn-countably-compact-first-countable.md) but [not first countable](../../theorems/product-first-countable-first-factor.md): the compact space $X$ is [Fréchet–Urysohn](../rational-sequence-compactification/frechet-urysohn.md) but [not first countable](../rational-sequence-compactification/first-countable.md), and $Y$ is [first countable](../../theorems/second-countable-implies-first-countable.md). It is [separable](../../theorems/product-separable.md), because [$X$](../../theorems/one-point-compactification-separable.md) and [$Y$](../../theorems/second-countable-implies-separable.md) are.
