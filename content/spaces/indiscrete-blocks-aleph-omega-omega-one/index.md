---
name: '$\aleph_\omega$ indiscrete blocks of $\aleph_1$ points'
aliases: []
construction:
  operator: product
  args: [discrete-aleph-omega, indiscrete-omega-one]
forms:
  subject: 'the disjoint union of $\aleph_\omega$ indiscrete spaces with $\aleph_1$ points each'
---
## Definition

Let $D$ be [the discrete space of cardinality $\aleph_\omega$](../discrete-aleph-omega/index.md) and let $I$ be [the indiscrete space $\omega_1$](../indiscrete-omega-one/index.md). The space is the
[product](../../operators/product.md) $D \times I$. Its open sets are the unions of blocks $\{d\} \times I$ with $d \in D$.

## Description

The space is [homogeneous](../../theorems/product-homogeneous.md) and has a
[partition topology](../../theorems/product-partition-topology.md), since both factors have these properties. It has $\aleph_\omega$ blocks, each of
cardinality $\aleph_1$. Each block is open and closed and carries the indiscrete topology.
