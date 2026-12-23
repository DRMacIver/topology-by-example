---
name: "Product of the pathless circle limit, its diagonal quotient and the Hilbert cube with two dense sets declared open"
construction:
  operator: product
  args: [pathless-diagonal-quotient-product, twin-dense-hilbert-cube]
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: "TopologyByExample.PathlessQuotient.Space × TopologyByExample.TwinCube.Space"
  module: TopologyByExample.Spaces.MixedOperatorSpaces
forms:
  subject: "the product of the pathless circle limit, its diagonal quotient and the Hilbert cube with two dense sets declared open"
---
## Definition

Let $X$ be the [product of the pathless circle limit and its diagonal quotient](../pathless-diagonal-quotient-product/index.md), and let $Y$ be the [Hilbert cube with two dense sets declared open](../twin-dense-hilbert-cube/index.md). The space is the [product](../../operators/product.md) $X\times Y$.

## Description

The space $X$ is [compact](../pathless-diagonal-quotient-product/compact.md) and [Hausdorff](../pathless-diagonal-quotient-product/t2.md), so it is completely regular, and hence [functionally Hausdorff](../../theorems/completely-regular-t0-implies-functionally-hausdorff.md) and [semiregular](../../theorems/regular-implies-semiregular.md). The space $Y$ is [functionally Hausdorff](../twin-dense-hilbert-cube/functionally-hausdorff.md) and [semiregular](../twin-dense-hilbert-cube/semiregular.md) but [not regular](../twin-dense-hilbert-cube/regular.md). So the product is [functionally Hausdorff](../../theorems/product-functionally-hausdorff.md) and [semiregular](../../theorems/product-semiregular.md) but [not regular](../../theorems/product-regular.md).

The space $Y$ is [second countable](../twin-dense-hilbert-cube/second-countable.md), hence [Lindelöf](../../theorems/second-countable-implies-lindelof.md), and it is [metacompact](../twin-dense-hilbert-cube/metacompact.md). As $X$ is compact, the product is [Lindelöf](../../theorems/product-lindelof-compact-factor.md) and [metacompact](../../theorems/product-metacompact-compact-factor.md). As $X$ is compact and $Y$ is [pseudocompact](../twin-dense-hilbert-cube/pseudocompact.md), the product is [pseudocompact](../../theorems/product-pseudocompact-compact-factor.md). It is [not σ-compact](../../theorems/product-sigma-compact.md) and [a countable union of nowhere dense sets](../../theorems/product-second-category-factors.md), since $Y$ is [not σ-compact](../twin-dense-hilbert-cube/sigma-compact.md) and [a countable union of nowhere dense sets](../twin-dense-hilbert-cube/second-category.md).

The product is [Fréchet–Urysohn](../../theorems/product-frechet-urysohn-countably-compact-first-countable.md) but [not first countable](../../theorems/product-first-countable-first-factor.md): the compact space $X$ is [Fréchet–Urysohn](../pathless-diagonal-quotient-product/frechet-urysohn.md) but [not first countable](../pathless-diagonal-quotient-product/first-countable.md), and $Y$ is [first countable](../../theorems/second-countable-implies-first-countable.md). It is [separable](../../theorems/product-separable.md), because [$X$](../pathless-diagonal-quotient-product/separable.md) and [$Y$](../../theorems/second-countable-implies-separable.md) are.

The product is [connected](../../theorems/product-connected.md) and [locally connected](../../theorems/product-locally-connected.md): $X$ is [connected](../pathless-diagonal-quotient-product/connected.md) and [locally connected](../pathless-diagonal-quotient-product/locally-connected.md), and $Y$ is [injectively path connected](../twin-dense-hilbert-cube/injectively-path-connected.md) and [locally injectively path connected](../twin-dense-hilbert-cube/locally-injectively-path-connected.md), hence [connected](../../theorems/path-connected-implies-connected.md) and [locally connected](../../theorems/locally-path-connected-implies-locally-connected.md). It is [not path connected](../../theorems/product-path-connected.md), because every path in $X$ is [constant](../pathless-diagonal-quotient-product/totally-path-disconnected.md). It does contain [nonconstant paths](../../theorems/product-totally-path-disconnected.md), since $Y$ does.
