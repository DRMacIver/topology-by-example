---
name: '$\aleph_2$ indiscrete blocks of two points'
aliases: []
construction:
  operator: product
  args: [discrete-omega-two, indiscrete-pair]
forms:
  subject: 'the disjoint union of $\aleph_2$ indiscrete spaces with two points each'
---
## Definition

Let $D$ be [the discrete space $\omega_2$](../discrete-omega-two/index.md) and let $I$ be [the two-point indiscrete space $\{0, 1\}$](../indiscrete-pair/index.md). The space is the
[product](../../operators/product.md) $D \times I$. Its open sets are the unions of blocks $\{d\} \times I$ with $d \in D$.

## Description

The space is [homogeneous](../../theorems/product-homogeneous.md) and has a
[partition topology](../../theorems/product-partition-topology.md), since both factors have these properties. It has $\aleph_2$ blocks, each of
cardinality $2$. Each block is open and closed and carries the indiscrete topology.
