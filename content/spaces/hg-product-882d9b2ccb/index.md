---
name: '$\mathbb{N}$-indexed disjoint copies of the cofinite-point extension of the Hausdorff torsion non-compact-open space'
aliases: []
construction:
  operator: product
  args: [discrete-naturals, cofinite-point-t2-torsion-non-compact-open-space]
forms:
  subject: 'countably many copies of the cofinite-point extension of the Hausdorff torsion non-compact-open space'
---
## Definition

Let $D$ be [the countably infinite discrete space](../discrete-naturals/index.md) and let $X$ be [the cofinite-point extension of the Hausdorff torsion non-compact-open space](../cofinite-point-t2-torsion-non-compact-open-space/index.md).
Give $D \times X$ the [product topology](../../operators/product.md). Equivalently, take one disjoint copy of $X$ for each $d \in D$. Since each singleton in $D$ is open, a set is open precisely when its trace on each copy is open there.

## Description

Since $D$ is infinite and discrete, it [admits a homeomorphism of infinite order](../../theorems/discrete-torsion-homeo-implies-finite.md). Acting on the first coordinate [preserves the order](../../theorems/product-torsion-homeo-reflects.md) because $X$ is nonempty.
