---
name: 'Two copies of the right order topology on a set of reals with no least and no greatest element'
aliases: []
construction:
  operator: product
  args: [finite-discrete, right-order-reals]
forms:
  subject: 'two copies of the right order topology on a set of reals with no least and no greatest element'
---
## Definition

Let $X$ be [the reals with the right order topology](../right-order-reals/index.md) and give $D=\{0,1\}$ the [discrete topology](../finite-discrete/index.md).
Take the [product](../../operators/product.md) $D \times X$. A set $U$ is open precisely when $\{x \in X : (d,x) \in U\}$ is open in $X$ for every $d \in D$.

## Description

The sets $\{d\}\times X$ are clopen copies of $X$. Interchanging the two copies by $(d,x)\mapsto(1-d,x)$ preserves the open sets in both directions.
