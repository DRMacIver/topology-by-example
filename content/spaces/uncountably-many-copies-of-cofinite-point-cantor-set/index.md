---
name: '$\mathbb{R}$-indexed disjoint copies of the cofinite-point extension of the Cantor set'
aliases: []
construction:
  operator: product
  args: [discrete-reals, cofinite-point-cantor-set]
forms:
  subject: 'uncountably many copies of the cofinite-point extension of the Cantor set'
---
## Definition

Let $X$ be [the cofinite-point extension of the Cantor set](../cofinite-point-cantor-set/index.md) and give $D=\mathbb{R}$ the [discrete topology](../discrete-reals/index.md).
Take the [product](../../operators/product.md) $D \times X$. A set $U$ is open precisely when $\{x \in X : (d,x) \in U\}$ is open in $X$ for every $d \in D$.

## Description

The sets $\{d\}\times X$ are clopen copies of $X$. As $X$ is nonempty, the [homeomorphism group is uncountable and contains an element of infinite order](../../theorems/product-discrete-infinite-factor.md).
