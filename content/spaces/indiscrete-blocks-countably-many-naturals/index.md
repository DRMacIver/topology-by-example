---
name: '$\aleph_0$ indiscrete blocks of $\aleph_0$ points'
aliases: []
construction:
  operator: product
  args: [discrete-naturals, indiscrete-naturals]
forms:
  subject: 'the disjoint union of countably infinitely many indiscrete spaces with $\aleph_0$ points each'
---
## Definition

Let $D$ be [the countably infinite discrete space](../discrete-naturals/index.md) and let $I$ be [the countably infinite indiscrete space](../indiscrete-naturals/index.md). The space is the
[product](../../operators/product.md) $D \times I$. Its open sets are the unions of blocks $\{d\} \times I$ with $d \in D$.

## Description

The space is [homogeneous](../../theorems/product-homogeneous.md) and has a
[partition topology](../../theorems/product-partition-topology.md), since both factors have these properties. It has $\aleph_0$ blocks, each of
cardinality $\aleph_0$. Each block is open and closed and carries the indiscrete topology.
