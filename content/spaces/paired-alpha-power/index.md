---
name: Countable power of the matrix with incompatible diagonals
construction:
  operator: countable-power
  args: [paired-alpha-matrix]
lean:
  type: 'ℕ → TopologyByExample.Alpha.Crossed.Joined (TopologyByExample.Alpha.Crossed.Labels.incompatible)'
  module: TopologyByExample.Theorems.AlphaCrossedFan
forms:
  subject: the countable power of the matrix with incompatible diagonals
---
## Definition

Let $X$ be the specific [matrix with incompatible diagonals](../paired-alpha-matrix/index.md).
The space is the [countable power](../../operators/countable-power.md)
$X^{\mathbb N}$ with the product topology.

## Description

Its [failure of $\alpha_4$](alpha-4.md) is already witnessed in the
[square](../paired-alpha-square/index.md), embedded using sequences
constant from the second term onwards.
The countable power is also [nonsequential](sequential.md).
It has [countable strong fan tightness](countable-strong-fan-tightness.md).
