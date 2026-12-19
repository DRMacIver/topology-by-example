---
name: 'Three copies of an incidence space of a non-Boolean abelian torsion group'
aliases: []
construction:
  operator: product
  args: [discrete-three, incidence-abelian-torsion]
forms:
  subject: 'three copies of an incidence space of a non-Boolean abelian torsion group'
---
## Definition

Let $X$ be the [incidence space constructed](../incidence-abelian-torsion/index.md) on the direct sum of countably many copies of $C_3$ and give $D=\{0,1,2\}$ the [discrete topology](../discrete-three/index.md).
Take the [product](../../operators/product.md) $D \times X$. A set $U$ is open precisely when $\{x \in X : (d,x) \in U\}$ is open in $X$ for every $d \in D$.

## Description

The sets $\{d\}\times X$ are clopen copies of $X$. Every permutation $\sigma$ of the three indices gives a homeomorphism $(d,x)\mapsto(\sigma(d),x)$, since it merely permutes the three open traces.
