---
name: '$\mathfrak c$ indiscrete blocks of $\mathfrak c$ points'
aliases: []
construction:
  operator: product
  args: [discrete-reals, indiscrete-reals]
forms:
  subject: 'the disjoint union of $\mathfrak c$ indiscrete spaces with $\mathfrak c$ points each'
---
## Definition

Let $D$ be [the set $\mathbb R$ with the discrete topology](../discrete-reals/index.md) and let $I$ be [the set $\mathbb R$ with the indiscrete topology](../indiscrete-reals/index.md). The space is the
[product](../../operators/product.md) $D \times I$. Its open sets are the unions of blocks $\{d\} \times I$ with $d \in D$.

## Description

The space is [homogeneous](../../theorems/product-homogeneous.md) and has a
[partition topology](../../theorems/product-partition-topology.md), since both factors have these properties. It has $\mathfrak c$ blocks, each of
cardinality $\mathfrak c$. Each block is open and closed and carries the indiscrete topology.
