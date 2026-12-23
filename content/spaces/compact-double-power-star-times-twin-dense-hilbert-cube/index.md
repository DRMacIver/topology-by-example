---
name: "Compact double power star times the Hilbert cube with two dense sets declared open"
construction:
  operator: product
  args: [compact-double-power-star, twin-dense-hilbert-cube]
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: "TopologyByExample.CompactDoublePowerStar.Space × TopologyByExample.TwinCube.Space"
  module: TopologyByExample.Spaces.MixedOperatorSpaces
forms:
  subject: "the product of the compact double power star and the Hilbert cube with two dense sets declared open"
---
## Definition

Let $X$ be the [compact double power star](../compact-double-power-star/index.md), and let $Y$ be the [Hilbert cube with two dense sets declared open](../twin-dense-hilbert-cube/index.md). The space is the [product](../../operators/product.md) $X\times Y$.

## Description

The space $X$ is [compact](../compact-double-power-star/compact.md) and [Hausdorff](../compact-double-power-star/t2.md), so it is completely regular, and hence [functionally Hausdorff](../../theorems/completely-regular-t0-implies-functionally-hausdorff.md) and [semiregular](../../theorems/regular-implies-semiregular.md). The space $Y$ is [functionally Hausdorff](../twin-dense-hilbert-cube/functionally-hausdorff.md) and [semiregular](../twin-dense-hilbert-cube/semiregular.md) but [not regular](../twin-dense-hilbert-cube/regular.md). So the product is [functionally Hausdorff](../../theorems/product-functionally-hausdorff.md) and [semiregular](../../theorems/product-semiregular.md) but [not regular](../../theorems/product-regular.md).

The space $Y$ is [second countable](../twin-dense-hilbert-cube/second-countable.md), hence [Lindelöf](../../theorems/second-countable-implies-lindelof.md), and it is [metacompact](../twin-dense-hilbert-cube/metacompact.md). As $X$ is compact, the product is [Lindelöf](../../theorems/product-lindelof-compact-factor.md) and [metacompact](../../theorems/product-metacompact-compact-factor.md). As $X$ is compact and $Y$ is [pseudocompact](../twin-dense-hilbert-cube/pseudocompact.md), the product is [pseudocompact](../../theorems/product-pseudocompact-compact-factor.md). It is [not σ-compact](../../theorems/product-sigma-compact.md) and [a countable union of nowhere dense sets](../../theorems/product-second-category-factors.md), since $Y$ is [not σ-compact](../twin-dense-hilbert-cube/sigma-compact.md) and [a countable union of nowhere dense sets](../twin-dense-hilbert-cube/second-category.md).

The product is [Fréchet–Urysohn](../../theorems/product-frechet-urysohn-countably-compact-first-countable.md) but [not first countable](../../theorems/product-first-countable-first-factor.md): the space $X$ has [more than $2^{\mathfrak c}$ points](../compact-double-power-star/cardinality-at-most-2-to-c.md), whereas [compact first-countable $T_1$ spaces have at most $\mathfrak c$ points](../../theorems/compact-first-countable-t1-implies-cardinality-at-most-c.md). So the compact space $X$ is [Fréchet–Urysohn](../compact-double-power-star/frechet-urysohn.md) but not first countable, and $Y$ is [first countable](../../theorems/second-countable-implies-first-countable.md). It does [not satisfy the countable chain condition](../../theorems/product-countable-chain-condition-first-factor.md), since $X$ does not: [compact Hausdorff Fréchet–Urysohn spaces with this condition have at most $\mathfrak c$ points](../../theorems/compact-t2-frechet-urysohn-ccc-implies-cardinality-at-most-c.md). So it is [not separable](../../theorems/separable-implies-countable-chain-condition.md). It has [more than $2^{\mathfrak c}$ points](../../theorems/product-cardinality-at-most-2-to-c.md), since $X$ has.

The Hausdorff space $X$ is [connected](../compact-double-power-star/connected.md) and [locally path connected](../compact-double-power-star/locally-path-connected.md), and hence [path connected](../../theorems/connected-locally-path-connected-implies-path-connected.md). So it is [injectively path connected](../../theorems/hausdorff-path-connected-implies-injectively-path-connected.md) and [locally injectively path connected](../../theorems/hausdorff-locally-path-connected-implies-locally-injectively-path-connected.md). As $Y$ is [injectively path connected](../twin-dense-hilbert-cube/injectively-path-connected.md) and [locally injectively path connected](../twin-dense-hilbert-cube/locally-injectively-path-connected.md), the product is [injectively path connected](../../theorems/product-injectively-path-connected.md) and [locally injectively path connected](../../theorems/product-locally-injectively-path-connected.md).
