---
name: "Space of dyadic step functions with values in Roy's lattice without its lowest line, times the closed long lexicographic ray"
construction:
  operator: product
  args: [dyadic-steps-roy-lattice-upper, closed-long-lexicographic-ray]
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: "TopologyByExample.DyadicSteps TopologyByExample.RoyLattice.Upper × TopologyByExample.LongLexicographicClosedRay"
  module: TopologyByExample.Spaces.ClosedLexRay
forms:
  subject: "the product of the space of dyadic step functions with values in Roy's lattice without its lowest line and the closed long lexicographic ray"
---
## Definition

Let $L$ be [Roy's lattice without its lowest line](../roy-lattice-upper/index.md), and let $X$ be the [space of dyadic step functions with values in $L$](../dyadic-steps-roy-lattice-upper/index.md). Let $Y$ be the [closed long lexicographic ray](../closed-long-lexicographic-ray/index.md). The space is the [product](../../operators/product.md) $X\times Y$.

## Description

The space $L$ is [countable](../roy-lattice-upper/countable.md), [first countable](../roy-lattice-upper/first-countable.md), [Urysohn](../roy-lattice-upper/urysohn.md), [semiregular](../roy-lattice-upper/semiregular.md) and [connected](../roy-lattice-upper/has-dispersion-point.md). Hence $X$ is [countable](../../theorems/dyadic-step-functions-countable.md), [first countable](../../theorems/dyadic-step-functions-first-countable.md), [Urysohn](../../theorems/dyadic-step-functions-urysohn.md), [semiregular](../../theorems/dyadic-step-functions-semiregular.md) and [connected](../../theorems/dyadic-step-functions-connected.md), and it is also [locally connected](../../theorems/dyadic-step-functions-locally-connected.md). Since it is countable and connected, it is [strongly connected](../../theorems/connected-countable-implies-strongly-connected.md): every continuous real function on $X$ is constant. The space $L$ has more than one point, and so has $X$, because it contains the constant functions with values in $L$. Hence $X$ is not functionally Hausdorff, because [strongly connected functionally Hausdorff spaces have at most one point](../../theorems/strongly-connected-functionally-hausdorff-implies-subsingleton.md). It is not regular either, because [connected regular T₁ spaces with more than one point are uncountable](../../theorems/regular-connected-uncountable.md).

The topology of $Y$ is [the order topology of a complete linear order](../closed-long-lexicographic-ray/complete-linearly-orderable.md), so $Y$ is [compact](../../theorems/complete-linearly-orderable-implies-compact.md) and Hausdorff. It is [connected](../closed-long-lexicographic-ray/connected.md), hence [locally connected](../../theorems/linearly-orderable-connected-implies-locally-connected.md), and [every path in it is constant](../closed-long-lexicographic-ray/totally-path-disconnected.md). It is [not first countable](../closed-long-lexicographic-ray/first-countable.md). For a linearly ordered space this rules out both [countable tightness](../../theorems/linearly-orderable-countable-tightness-implies-first-countable.md) and [the countable chain condition](../../theorems/linearly-orderable-ccc-implies-first-countable.md). So the product [does not have countable tightness](../../theorems/product-countable-tightness-factors.md) and [does not satisfy the countable chain condition](../../theorems/product-countable-chain-condition-second-factor.md).

The product is [connected](../../theorems/product-connected.md) and [locally connected](../../theorems/product-locally-connected.md), but [every path in it is constant](../../theorems/product-totally-path-disconnected.md), since [countable T₁ spaces have only constant paths](../../theorems/countable-t1-implies-totally-path-disconnected.md). The compact Hausdorff space $Y$ is regular, and therefore [Urysohn](../../theorems/t0-regular-implies-urysohn.md) and [semiregular](../../theorems/regular-implies-semiregular.md). So the product is [Urysohn](../../theorems/product-urysohn.md) and [semiregular](../../theorems/product-semiregular.md). Because of $X$, it is [not regular](../../theorems/product-regular.md) and [not functionally Hausdorff](../../theorems/product-functionally-hausdorff.md).

The space $X$ is [σ-compact](../../theorems/countable-implies-sigma-compact.md), because it is countable, and [pseudocompact](../../theorems/strongly-connected-implies-pseudocompact.md), because its continuous real functions are constant. Since $Y$ is compact, the product is [σ-compact](../../theorems/product-sigma-compact.md) and [pseudocompact](../../theorems/product-pseudocompact-compact-factor.md) too. It is [a countable union of nowhere dense sets](../../theorems/product-second-category-factors.md), because [$X$ is](../../theorems/dyadic-step-functions-not-second-category.md). It is [not countably paracompact](../../theorems/product-countably-paracompact-first-factor.md), since [first countable, countably paracompact Hausdorff spaces are regular](../../theorems/r1-first-countable-countably-paracompact-implies-regular.md) and $X$ is not regular.
