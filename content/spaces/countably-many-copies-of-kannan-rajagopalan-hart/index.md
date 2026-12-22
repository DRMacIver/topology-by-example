---
name: '$\mathbb{N}$-indexed disjoint copies of the Kannan–Rajagopalan–Hart space'
aliases: []
construction:
  operator: product
  args: [discrete-naturals, kannan-rajagopalan-hart]
forms:
  subject: 'countably many copies of the Kannan–Rajagopalan–Hart space'
---
## Definition

Let $D$ be [the countably infinite discrete space](../discrete-naturals/index.md) and let $X$ be [the Kannan–Rajagopalan–Hart space](../kannan-rajagopalan-hart/index.md).
Give $D \times X$ the [product topology](../../operators/product.md). Equivalently, take one disjoint copy of $X$ for each $d \in D$. Since each singleton in $D$ is open, a set is open precisely when its trace on each copy is open there.

## Description

Since $D$ is infinite and discrete, it [admits a homeomorphism of infinite order](../../theorems/discrete-torsion-homeo-implies-finite.md). Acting on the first coordinate [preserves the order](../../theorems/product-torsion-homeo-reflects.md) because $X$ is nonempty.
