---
name: "Pseudo-arc times Roy's lattice without its lowest line"
construction:
  operator: product
  args: [pseudo-arc, roy-lattice-upper]
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: "TopologyByExample.PseudoArcConstruction.Space × TopologyByExample.RoyLattice.Upper"
  module: TopologyByExample.Spaces.MixedOperatorSpaces
forms:
  subject: "the product of the pseudo-arc and Roy's lattice without its lowest line"
---
## Definition

Let $X$ be the [pseudo-arc](../pseudo-arc/index.md), and let $Y$ be [Roy's lattice without its lowest line](../roy-lattice-upper/index.md). The space is the [product](../../operators/product.md) $X\times Y$.

## Description

The space $X$ is [compact](../pseudo-arc/compact.md) and [metrizable](../pseudo-arc/metrizable.md). The space $Y$ is [countable](../roy-lattice-upper/countable.md) and [connected](../roy-lattice-upper/has-dispersion-point.md), so [every continuous real function on it is constant](../../theorems/connected-countable-implies-strongly-connected.md). Hence it is [not functionally Hausdorff](../../theorems/strongly-connected-functionally-hausdorff-implies-subsingleton.md), but it is [Urysohn](../roy-lattice-upper/urysohn.md) and [semiregular](../roy-lattice-upper/semiregular.md). So the product is [Urysohn](../../theorems/product-urysohn.md) and [semiregular](../../theorems/product-semiregular.md) but [not functionally Hausdorff](../../theorems/product-functionally-hausdorff.md). It is [not regular](../../theorems/product-regular.md), since $Y$ is not: [countable connected $T_1$ spaces with more than one point are not regular](../../theorems/regular-connected-uncountable.md).

The space $Y$ is countable and [pseudocompact](../../theorems/strongly-connected-implies-pseudocompact.md), and as $X$ is compact, the product is [σ-compact](../../theorems/product-sigma-compact.md) and [pseudocompact](../../theorems/product-pseudocompact-compact-factor.md). It is [a countable union of nowhere dense sets](../../theorems/product-second-category-factors.md), since $Y$ is: it has [no isolated points](../roy-lattice-upper/has-isolated-point.md), and [countable $T_1$ spaces without isolated points are meagre](../../theorems/countable-t1-second-category-implies-isolated-point.md). The space $X$ is [second countable](../pseudo-arc/second-countable.md), and the countable space $Y$ is [first countable](../roy-lattice-upper/first-countable.md) and hence [second countable](../../theorems/countable-first-countable-implies-second-countable.md). So the same holds for [the product](../../theorems/product-second-countable.md).

The product is [connected](../../theorems/product-connected.md), because [$X$](../pseudo-arc/connected.md) and $Y$ are. Every path [in $X$](../pseudo-arc/totally-path-disconnected.md) and [in $Y$](../../theorems/countable-t1-implies-totally-path-disconnected.md) is constant, and so is every path [in the product](../../theorems/product-totally-path-disconnected.md). Although $Y$ has a [dispersion point](../roy-lattice-upper/has-dispersion-point.md), [no countable set has a totally disconnected complement](../../theorems/product-has-countable-dispersion-set-factors.md) in the product, since [this is so in $X$](../pseudo-arc/has-countable-dispersion-set.md).
