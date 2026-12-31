---
name: Square of the matrix with incompatible diagonals
construction:
  operator: product
  args: [paired-alpha-matrix, paired-alpha-matrix]
lean:
  type: 'TopologyByExample.Alpha.Crossed.Joined (TopologyByExample.Alpha.Crossed.Strong.model required_pos_tower_2d_number_2d_continuum) × TopologyByExample.Alpha.Crossed.Joined (TopologyByExample.Alpha.Crossed.Strong.model required_pos_tower_2d_number_2d_continuum)'
  module: TopologyByExample.Theorems.AlphaProductsStrongPower
forms:
  subject: the square of the matrix with incompatible diagonals
---
## Definition

Assume [the tower number equals the continuum](../../axioms/tower-number-continuum.md).
Let $X$ be the specific [matrix with incompatible diagonals](../paired-alpha-matrix/index.md).
The space is $X\times X$ with the [product topology](../../operators/product.md).

## Description

Pairing corresponding cells gives a sequence of rows witnessing
[failure of $\alpha_4$](alpha-4.md) in this countable space.
The square is also [nonsequential](sequential.md).
It has [countable strong fan tightness](countable-strong-fan-tightness.md).
