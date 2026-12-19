---
name: 'Three copies of the Kannan–Rajagopalan–Hart space'
aliases: []
construction:
  operator: product
  args: [discrete-three, kannan-rajagopalan-hart]
forms:
  subject: 'three copies of the Kannan–Rajagopalan–Hart space'
---
## Definition

Let $X$ be [the Kannan–Rajagopalan–Hart space](../kannan-rajagopalan-hart/index.md) and give $D=\{0,1,2\}$ the [discrete topology](../discrete-three/index.md).
Take the [product](../../operators/product.md) $D \times X$. A set $U$ is open precisely when $\{x \in X : (d,x) \in U\}$ is open in $X$ for every $d \in D$.

## Description

The sets $\{d\}\times X$ are clopen copies of $X$. Every permutation $\sigma$ of the three indices gives a homeomorphism $(d,x)\mapsto(\sigma(d),x)$, since it merely permutes the three open traces.
