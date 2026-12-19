---
name: 'Uncountably many copies of the right order topology on a set of reals with no least and no greatest element'
aliases: []
construction:
  operator: product
  args: [discrete-reals, right-order-reals]
forms:
  subject: 'uncountably many copies of the right order topology on a set of reals with no least and no greatest element'
---
## Definition

Let $X$ be [the reals with the right order topology](../right-order-reals/index.md) and give $D=\mathbb{R}$ the [discrete topology](../discrete-reals/index.md).
Take the [product](../../operators/product.md) $D \times X$. A set $U$ is open precisely when $\{x \in X : (d,x) \in U\}$ is open in $X$ for every $d \in D$.

## Description

The sets $\{d\}\times X$ are clopen copies of $X$. As $X$ is nonempty, the [homeomorphism group is uncountable and contains an element of infinite order](../../theorems/product-discrete-infinite-factor.md).
