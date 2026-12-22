---
name: '$\aleph_0$ indiscrete blocks of $2^{2^{\mathfrak c}}$ points'
aliases: []
construction:
  operator: product
  args: [discrete-naturals, indiscrete-supercontinuum]
forms:
  subject: 'the disjoint union of countably infinitely many indiscrete spaces with $2^{2^{\mathfrak c}}$ points each'
---
## Definition

Let $D$ be [the countably infinite discrete space](../discrete-naturals/index.md) and let $I$ be [the set $\mathcal P(\mathcal P(\mathbb R))$ with the indiscrete topology](../indiscrete-supercontinuum/index.md). The space is the
[product](../../operators/product.md) $D \times I$. Its open sets are the unions of blocks $\{d\} \times I$ with $d \in D$.

## Description

The space is [homogeneous](../../theorems/product-homogeneous.md) and has a
[partition topology](../../theorems/product-partition-topology.md), since both factors have these properties. It has $\aleph_0$ blocks, each of
cardinality $2^{2^{\mathfrak c}}$. Each block is open and closed and carries the indiscrete topology.
