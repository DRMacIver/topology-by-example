---
name: 'Two copies of the open extension of the one-point space'
aliases: []
construction:
  operator: product
  args: [finite-discrete, one-point-open-extension]
lean:
  type: "Bool × TopologyByExample.OpenExtension Unit"
  module: TopologyByExample.Operators.SparseTwin001
forms:
  subject: 'two copies of the open extension of the one-point space'
---
## Definition

Let $X$ be [the open extension of the one-point space](../one-point-open-extension/index.md) and give $D=\{0,1\}$ the [discrete topology](../finite-discrete/index.md).
Take the [product](../../operators/product.md) $D \times X$. A set $U$ is open precisely when $\{x \in X : (d,x) \in U\}$ is open in $X$ for every $d \in D$.

## Description

The sets $\{d\}\times X$ are clopen copies of $X$. Interchanging the two copies by $(d,x)\mapsto(1-d,x)$ preserves the open sets in both directions.
