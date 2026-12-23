---
name: "Gated βℕ-fan times the tree of copies of Roy's lattice"
construction:
  operator: product
  args: [gated-beta-fan, roy-ladder]
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: "TopologyByExample.GatedBetaFan.Space × TopologyByExample.RoyLadder"
  module: TopologyByExample.Spaces.MixedOperatorSpaces
forms:
  subject: "the product of the gated βℕ-fan and the tree of copies of Roy's lattice"
---
## Definition

Let $X$ be the [gated βℕ-fan](../gated-beta-fan/index.md), and let $Y$ be the [tree of copies of Roy's lattice](../roy-ladder/index.md). The space is the [product](../../operators/product.md) $X\times Y$.

## Description

The space $X$ is [compact](../gated-beta-fan/compact.md) and [Hausdorff](../gated-beta-fan/t2.md), and hence [Urysohn](../../theorems/t0-regular-implies-urysohn.md) and [semiregular](../../theorems/regular-implies-semiregular.md). The space $Y$ is [countable](../roy-ladder/countable.md) and [connected](../roy-ladder/has-dispersion-point.md), so [every continuous real function on it is constant](../../theorems/connected-countable-implies-strongly-connected.md). Hence it is [not functionally Hausdorff](../../theorems/strongly-connected-functionally-hausdorff-implies-subsingleton.md), but it is [Urysohn](../roy-ladder/urysohn.md) and [semiregular](../roy-ladder/semiregular.md). So the product is [Urysohn](../../theorems/product-urysohn.md) and [semiregular](../../theorems/product-semiregular.md) but [not functionally Hausdorff](../../theorems/product-functionally-hausdorff.md). It is [not regular](../../theorems/product-regular.md), since $Y$ is not: [countable connected $T_1$ spaces with more than one point are not regular](../../theorems/regular-connected-uncountable.md).

The space $Y$ is [σ-compact](../../theorems/countable-implies-sigma-compact.md) and [pseudocompact](../../theorems/strongly-connected-implies-pseudocompact.md), and as $X$ is compact, the product is [σ-compact](../../theorems/product-sigma-compact.md) and [pseudocompact](../../theorems/product-pseudocompact-compact-factor.md). It is [separable](../../theorems/product-separable.md), because [$X$](../gated-beta-fan/separable.md) and [$Y$](../../theorems/countable-implies-separable.md) are. It has [more than $\mathfrak c$ points](../../theorems/product-cardinality-at-most-c.md), since $X$ contains [a copy of $\beta\mathbb N$](../gated-beta-fan/contains-beta-nat.md) and so has [more than $\mathfrak c$ points](../../theorems/contains-beta-nat-implies-not-cardinality-at-most-c.md). It is [not countably tight](../../theorems/product-countable-tightness-factors.md), since [$X$ is not](../../theorems/contains-beta-nat-implies-not-countable-tightness.md), again because it contains $\beta\mathbb N$.

The convergent sequences [of $X$](../gated-beta-fan/sequentially-discrete.md) and [of $Y$](../roy-ladder/sequentially-discrete.md) are eventually constant, and so are those [of the product](../../theorems/product-sequentially-discrete.md). But the product [has infinite compact subsets](../../theorems/product-anticompact.md), for example the copies of $X$. It is [connected](../../theorems/product-connected.md), because [$X$](../gated-beta-fan/connected.md) and $Y$ are, and every path in it is [constant](../../theorems/sequentially-discrete-implies-totally-path-disconnected.md).
