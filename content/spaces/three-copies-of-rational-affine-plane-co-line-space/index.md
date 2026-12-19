---
name: 'Three copies of the rational affine plane co-line space'
aliases: []
construction:
  operator: product
  args: [discrete-three, rational-affine-plane-co-line-space]
forms:
  subject: 'three copies of the rational affine plane co-line space'
---
## Definition

Let $X$ be [the rational affine plane co-line space](../rational-affine-plane-co-line-space/index.md) and give $D=\{0,1,2\}$ the [discrete topology](../discrete-three/index.md).
Take the [product](../../operators/product.md) $D \times X$. A set $U$ is open precisely when $\{x \in X : (d,x) \in U\}$ is open in $X$ for every $d \in D$.

## Description

The sets $\{d\}\times X$ are clopen copies of $X$. Every permutation $\sigma$ of the three indices gives a homeomorphism $(d,x)\mapsto(\sigma(d),x)$, since it merely permutes the three open traces.
