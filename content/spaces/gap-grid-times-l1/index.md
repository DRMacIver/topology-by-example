---
name: 'Gap grid times $\ell^1(\mathcal{P}(\mathcal{P}(\mathbb{R})))$'
construction:
  operator: product
  args: [gap-grid, l1-supercontinuum]
lean:
  type: "TopologyByExample.Spaces.GapGrid.X × TopologyByExample.SizeThreeGapResolutions.L1SuperContinuum"
  module: TopologyByExample
forms:
  subject: 'the product of the gap grid and $\ell^1(\mathcal{P}(\mathcal{P}(\mathbb{R})))$'
---
## Definition

Let $G$ be the [gap grid](../gap-grid/index.md) and let
$E$ be the [Banach space $\ell^1(\mathcal{P}(\mathcal{P}(\mathbb{R})))$](../l1-supercontinuum/index.md).
Give $G \times E$ the [product topology](../../operators/product.md).

## Description

The [countable](../gap-grid/countable.md) grid is
[not injectively path connected](../../theorems/countable-injectively-path-connected-implies-subsingleton.md),
yet $G \times E$ is [injectively path connected](../../theorems/product-ultraconnected-injectively-path-connected.md).
Even when two distinct points $(x,u)$ and $(y,u)$ have the same vector coordinate,
an injective path joins them. The vector travels out along a nonconstant
[line segment](../l1-supercontinuum/injectively-path-connected.md) and back.
The grid coordinate is $x$ before the midpoint, $y$ after it and a
[common lower bound](../gap-grid/ultraconnected.md) at the midpoint.

The principal upper sets form a countable base for $G$, hence a
[σ-locally finite base](../../theorems/second-countable-implies-sigma-locally-finite-base.md).
The [completely metrizable](../l1-supercontinuum/completely-metrizable.md)
space $E$ also has [such a base](../../theorems/metrizable-implies-sigma-locally-finite-base.md).
Therefore [so does the product](../../theorems/product-sigma-locally-finite-base.md). The product has
[cardinality greater than $2^{\mathfrak{c}}$](../../theorems/product-cardinality-at-most-2-to-c.md),
since it contains a copy of [$E$](../l1-supercontinuum/cardinality-at-most-2-to-c.md).
It is [meagre](../../theorems/product-second-category-factors.md).
The closed sets $\{((i,j),u) : i \le n\}$ for $n \in \mathbb{N}$ cover it
and have empty interior, since every neighbourhood allows arbitrarily large $i$.

The product is [not countably metacompact](../../theorems/product-countably-metacompact-first-factor.md).
The open sets $U_n = \{((i,j),u) : i \ge -n\}$ for $n \in \mathbb{N}$ cover the product.
Each meets $A = \{((-n,0),0) : n \in \mathbb{N}\}$ in only finitely many points.
Any refining open cover must therefore have infinitely many members meeting $A$.
All of them contain $((0,0),0)$ by upward closure in the grid coordinate.
