---
name: 'Two copies of the rigid continuum cube'
aliases: []
construction:
  operator: product
  args: [finite-discrete, rigid-continuum-cube]
forms:
  subject: 'two copies of the rigid continuum cube'
---
## Definition

Let $X$ be [the rigid continuum cube](../rigid-continuum-cube/index.md) and give $D=\{0,1\}$ the [discrete topology](../finite-discrete/index.md).
Take the [product](../../operators/product.md) $D \times X$. A set $U$ is open precisely when $\{x \in X : (d,x) \in U\}$ is open in $X$ for every $d \in D$.

## Description

The sets $\{d\}\times X$ are clopen copies of $X$. Interchanging the two copies by $(d,x)\mapsto(1-d,x)$ preserves the open sets in both directions.
