---
name: 'Two indiscrete blocks of $\aleph_1$ points'
aliases: []
construction:
  operator: product
  args: [finite-discrete, indiscrete-omega-one]
forms:
  subject: 'the disjoint union of two indiscrete spaces with $\aleph_1$ points each'
---
## Definition

Let $D$ be [the two-point discrete space $\{0, 1\}$](../finite-discrete/index.md) and let $I$ be [the indiscrete space $\omega_1$](../indiscrete-omega-one/index.md). The space is the
[product](../../operators/product.md) $D \times I$. Its open sets are the unions of blocks $\{d\} \times I$ with $d \in D$.

## Description

The space is [homogeneous](../../theorems/product-homogeneous.md) and has a
[partition topology](../../theorems/product-partition-topology.md), since both factors have these properties. It has two blocks, each of
cardinality $\aleph_1$. Each block is open and closed and carries the indiscrete topology.
