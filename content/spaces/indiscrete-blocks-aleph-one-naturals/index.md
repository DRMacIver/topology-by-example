---
name: '$\aleph_1$ indiscrete blocks of $\aleph_0$ points'
aliases: []
construction:
  operator: product
  args: [discrete-ordinal-limit-successors, indiscrete-naturals]
forms:
  subject: 'the disjoint union of $\aleph_1$ indiscrete spaces with $\aleph_0$ points each'
---
## Definition

Let $D$ be [the discrete space of successors of nonzero countable limit ordinals, which has $\aleph_1$ points](../discrete-ordinal-limit-successors/index.md) and let $I$ be [the countably infinite indiscrete space](../indiscrete-naturals/index.md). The space is the
[product](../../operators/product.md) $D \times I$. Its open sets are the unions of blocks $\{d\} \times I$ with $d \in D$.

## Description

The space is [homogeneous](../../theorems/product-homogeneous.md) and has a
[partition topology](../../theorems/product-partition-topology.md), since both factors have these properties. It has $\aleph_1$ blocks, each of
cardinality $\aleph_0$. Each block is open and closed and carries the indiscrete topology.
