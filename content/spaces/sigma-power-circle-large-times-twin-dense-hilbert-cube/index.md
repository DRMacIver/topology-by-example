---
name: "$\\Sigma$-power of the circle group with index set $\\mathcal P(\\mathcal P(\\mathbb R))$ times the Hilbert cube with two dense sets declared open"
construction:
  operator: product
  args: [sigma-power-circle-large, twin-dense-hilbert-cube]
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: "↥(TopologyByExample.sigmaProduct (Set (Set ℝ)) Circle) × TopologyByExample.TwinCube.Space"
  module: TopologyByExample.Spaces.TwinCube
forms:
  subject: "the product of the $\\Sigma$-power of the circle group with index set $\\mathcal P(\\mathcal P(\\mathbb R))$ and the Hilbert cube with two dense sets declared open"
---
## Definition

Let $X$ be the [$\Sigma$-power of the circle group with index set $\mathcal P(\mathcal P(\mathbb R))$](../sigma-power-circle-large/index.md), and let $Y$ be the [Hilbert cube with two dense sets declared open](../twin-dense-hilbert-cube/index.md). The space is the [product](../../operators/product.md) $X\times Y$.

## Description

The space $X$ is [countably compact](../../families/sigma-powers/values/countably-compact.md) and [normal](../../families/sigma-powers/values/normal.md), but it is neither [separable](../../families/sigma-powers/values/separable.md) nor [first countable](../../families/sigma-powers/values/first-countable.md). The space $Y$ is [second countable](../twin-dense-hilbert-cube/second-countable.md), but it is [not regular](../twin-dense-hilbert-cube/regular.md). So the product is [not separable](../../theorems/product-separable-first-factor.md), [not first countable](../../theorems/product-first-countable-first-factor.md) and [not regular](../../theorems/product-regular.md). It still satisfies the [countable chain condition](../../theorems/product-countable-chain-condition-separable.md), because $X$ [does](../../families/sigma-powers/values/countable-chain-condition.md) and $Y$ is [separable](../../theorems/second-countable-implies-separable.md). Since $X$ has [more than $2^{\mathfrak c}$ points](../../families/sigma-powers/values/cardinality-large.md), so does [the product](../../theorems/product-cardinality-at-most-2-to-c.md).

Both factors are pseudocompact, and as $X$ is even [sequentially compact](../../families/sigma-powers/values/sequentially-compact.md) and $Y$ is [pseudocompact](../twin-dense-hilbert-cube/pseudocompact.md), the product is [pseudocompact](../../theorems/product-pseudocompact-sequentially-compact-factor.md). It is [not metacompact](../../theorems/product-metacompact-first-factor.md), since $X$ is countably compact but [not compact](../../families/sigma-powers/values/compact.md), and hence [not metacompact](../../theorems/metacompact-countably-compact-implies-compact.md). The factor $Y$ is [a countable union of nowhere dense sets](../twin-dense-hilbert-cube/second-category.md), which passes to [the product](../../theorems/product-second-category-factors.md).

The product is [path connected](../../theorems/product-path-connected.md) and [locally path connected](../../theorems/product-locally-path-connected.md), because [$X$](../../families/sigma-powers/values/path-connected.md) and [$Y$](../../theorems/injectively-path-connected-implies-path-connected.md) are path connected and [$X$](../../families/sigma-powers/values/locally-path-connected.md) and [$Y$](../../theorems/locally-injectively-path-connected-implies-locally-path-connected.md) are locally path connected.
