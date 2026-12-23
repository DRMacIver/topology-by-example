---
name: "$\\Sigma$-power of the group with two elements with index set $\\mathcal P(\\mathcal P(\\mathbb R))$ times the Cantor set with two dense sets declared open"
construction:
  operator: product
  args: [sigma-power-two-point-group-large, twin-dense-cantor-set]
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: "↥(TopologyByExample.sigmaProduct (Set (Set ℝ)) (Multiplicative (ZMod 2))) × TopologyByExample.TwinCantor.Space"
  module: TopologyByExample.Spaces.TwinCantor
forms:
  subject: "the product of the $\\Sigma$-power of the group with two elements with index set $\\mathcal P(\\mathcal P(\\mathbb R))$ and the Cantor set with two dense sets declared open"
---
## Definition

Let $X$ be the [$\Sigma$-power of the group with two elements with index set $\mathcal P(\mathcal P(\mathbb R))$](../sigma-power-two-point-group-large/index.md), and let $Y$ be the [Cantor set with two dense sets declared open](../twin-dense-cantor-set/index.md). The space is the [product](../../operators/product.md) $X\times Y$.

## Description

The space $X$ is [countably compact](../../families/sigma-powers/values/countably-compact.md) and [normal](../../families/sigma-powers/values/normal.md), but it is neither [separable](../../families/sigma-powers/values/separable.md) nor [first countable](../../families/sigma-powers/values/first-countable.md). The space $Y$ is [second countable](../twin-dense-cantor-set/second-countable.md), but it is [not regular](../twin-dense-cantor-set/regular.md). So the product is [not separable](../../theorems/product-separable-first-factor.md), [not first countable](../../theorems/product-first-countable-first-factor.md) and [not regular](../../theorems/product-regular.md). It still satisfies the [countable chain condition](../../theorems/product-countable-chain-condition-separable.md), because $X$ [does](../../families/sigma-powers/values/countable-chain-condition.md) and $Y$ is [separable](../../theorems/second-countable-implies-separable.md). Since $X$ has [more than $2^{\mathfrak c}$ points](../../families/sigma-powers/values/cardinality-large.md), so does [the product](../../theorems/product-cardinality-at-most-2-to-c.md).

Both factors are pseudocompact, and as $X$ is even [sequentially compact](../../families/sigma-powers/values/sequentially-compact.md) and $Y$ is [pseudocompact](../twin-dense-cantor-set/pseudocompact.md), the product is [pseudocompact](../../theorems/product-pseudocompact-sequentially-compact-factor.md). It is [not metacompact](../../theorems/product-metacompact-first-factor.md), since $X$ is countably compact but [not compact](../../families/sigma-powers/values/compact.md), and hence [not metacompact](../../theorems/metacompact-countably-compact-implies-compact.md). The factor $Y$ is [a countable union of nowhere dense sets](../twin-dense-cantor-set/second-category.md), which passes to [the product](../../theorems/product-second-category-factors.md).

Both [$X$](../../theorems/zero-dimensional-t0-implies-totally-separated.md) and [$Y$](../twin-dense-cantor-set/totally-separated.md) are totally separated, so [the product](../../theorems/product-totally-separated.md) is totally separated.
