---
name: 'Cantor cube of weight $2^{\mathfrak c}$ times the indiscrete pair'
construction:
  operator: product
  args: [cantor-cube-two-to-c, indiscrete-pair]
lean:
  type: "TopologyByExample.CantorCubeTwoToC.Space × WithTopology Bool ⊤"
  module: TopologyByExample
forms:
  subject: 'the product of the Cantor cube of weight $2^{\mathfrak c}$ and the indiscrete pair'
---
## Definition

Let $K=\{0,1\}^{\mathcal P(\mathbb R)}$ be the
[Cantor cube of weight $2^{\mathfrak c}$](../cantor-cube-two-to-c/index.md)
and give $P=\{0,1\}$ the [indiscrete topology](../indiscrete-pair/index.md).
In the [product](../../operators/product.md) $K\times P$ the open sets
are exactly the sets $U\times P$ with $U$ open in $K$.

## Description

The cube is [dyadic](../cantor-cube-two-to-c/dyadic.md), so
[it satisfies the countable chain condition](../../theorems/dyadic-implies-ccc.md).
Either singleton is dense in $P$, and hence the
[product satisfies the countable chain condition](../../theorems/product-countable-chain-condition-separable.md).
It is [not separable](../../theorems/product-separable-first-factor.md).
Indeed, if a countable set were dense, its projection $D$ would be
dense in $K$. There are at most $\mathfrak c$ functions from $D$ to
$\{0,1\}$, so two distinct coordinate projections would agree on $D$.
The nonempty open set where those coordinates differ would miss $D$.

Products of [clopen cylinders](../cantor-cube-two-to-c/zero-dimensional.md)
with $P$ form a clopen base. In particular the product is
[semiregular](../../theorems/product-semiregular.md).
For every $x\in K$, the points $(x,0)$ and $(x,1)$ have the same
neighbourhoods. Every continuous real-valued function takes the same
value at them, so the product is
[not functionally Hausdorff](../../theorems/product-functionally-hausdorff.md).
