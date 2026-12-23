---
name: "Countable complement extension topology times the tree of copies of Roy's lattice"
construction:
  operator: product
  args: [countable-complement-extension, roy-ladder]
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: "TopologyByExample.CountableComplementExtension × TopologyByExample.RoyLadder"
  module: TopologyByExample.Spaces.MixedOperatorSpaces
forms:
  subject: "the product of the countable complement extension topology and the tree of copies of Roy's lattice"
---
## Definition

Let $X$ be the [countable complement extension topology](../countable-complement-extension/index.md), and let $Y$ be the [tree of copies of Roy's lattice](../roy-ladder/index.md). The space is the [product](../../operators/product.md) $X\times Y$.

## Description

The space $X$ is [submetrizable](../countable-complement-extension/submetrizable.md), hence [functionally Hausdorff](../../theorems/submetrizable-implies-functionally-hausdorff.md). The space $Y$ is [countable](../roy-ladder/countable.md) and [connected](../roy-ladder/has-dispersion-point.md), so [every continuous real function on it is constant](../../theorems/connected-countable-implies-strongly-connected.md). Hence it is [not functionally Hausdorff](../../theorems/strongly-connected-functionally-hausdorff-implies-subsingleton.md), but it is [Urysohn](../roy-ladder/urysohn.md). So the product is [Urysohn](../../theorems/product-urysohn.md) but [not functionally Hausdorff](../../theorems/product-functionally-hausdorff.md). It is [not semiregular](../../theorems/product-semiregular.md), since [$X$ is not](../countable-complement-extension/semiregular.md).

All compact subsets [of $X$](../countable-complement-extension/anticompact.md) are finite. The convergent sequences in $Y$ are [eventually constant](../roy-ladder/sequentially-discrete.md), and as $Y$ is countable, [its compact subsets are finite](../../theorems/cardinality-less-than-c-not-has-nontrivial-convergent-sequence-implies-anticompact.md) too. The same is true [of the product](../../theorems/product-anticompact.md). So the convergent sequences in the product are eventually constant. The space $X$ is [Lindelöf](../countable-complement-extension/lindelof.md) and $Y$ is countable, so the product is [Lindelöf](../../theorems/product-lindelof-countable-factor.md). It is [not countably metacompact](../../theorems/product-countably-metacompact-first-factor.md) and [not separable](../../theorems/product-separable-first-factor.md), since $X$ is [not countably metacompact](../countable-complement-extension/countably-metacompact.md) and [not separable](../countable-complement-extension/separable.md). It satisfies the [countable chain condition](../../theorems/product-countable-chain-condition-separable.md), because [$X$ does](../countable-complement-extension/countable-chain-condition.md) and $Y$ is [separable](../../theorems/countable-implies-separable.md).

The product is [connected](../../theorems/product-connected.md), because [$X$](../countable-complement-extension/connected.md) and $Y$ are. It is [not pseudocompact](../../theorems/product-pseudocompact-first-factor.md), since [$X$ is not](../countable-complement-extension/pseudocompact.md), and it is [a countable union of nowhere dense sets](../../theorems/product-second-category-factors.md), since $Y$ is: it has [no isolated points](../../theorems/connected-t1-has-isolated-point-implies-subsingleton.md), and [countable $T_1$ spaces without isolated points are meagre](../../theorems/countable-t1-second-category-implies-isolated-point.md).
