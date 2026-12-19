---
name: 'Three copies of the rigid continuum cube'
aliases: []
construction:
  operator: product
  args: [discrete-three, rigid-continuum-cube]
forms:
  subject: 'three copies of the rigid continuum cube'
---
## Definition

Let $X$ be [the rigid continuum cube](../rigid-continuum-cube/index.md) and give $D=\{0,1,2\}$ the [discrete topology](../discrete-three/index.md).
Take the [product](../../operators/product.md) $D \times X$. A set $U$ is open precisely when $\{x \in X : (d,x) \in U\}$ is open in $X$ for every $d \in D$.

## Description

The sets $\{d\}\times X$ are clopen copies of $X$. Every permutation $\sigma$ of the three indices gives a homeomorphism $(d,x)\mapsto(\sigma(d),x)$, since it merely permutes the three open traces.
