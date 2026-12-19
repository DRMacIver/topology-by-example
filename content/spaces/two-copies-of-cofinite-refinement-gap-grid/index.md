---
name: 'Two copies of the gap grid with finite deletions'
aliases: []
construction:
  operator: product
  args: [finite-discrete, cofinite-refinement-gap-grid]
forms:
  subject: 'two copies of the gap grid with finite deletions'
---
## Definition

Let $X$ be [the gap grid with finite deletions](../cofinite-refinement-gap-grid/index.md) and give $D=\{0,1\}$ the [discrete topology](../finite-discrete/index.md).
Take the [product](../../operators/product.md) $D \times X$. A set $U$ is open precisely when $\{x \in X : (d,x) \in U\}$ is open in $X$ for every $d \in D$.

## Description

The sets $\{d\}\times X$ are clopen copies of $X$. Interchanging the two copies by $(d,x)\mapsto(1-d,x)$ preserves the open sets in both directions.
