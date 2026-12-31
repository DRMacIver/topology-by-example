---
name: Matrix with incompatible diagonals
family: paired-alpha-matrices
hypothesis: []
witness:
  p: TopologyByExample.Alpha.Crossed.Strong.model required_pos_tower_2d_number_2d_continuum
example: 'the matrix obtained from supports giving countable strong fan tightness of the countable power under $\mathfrak t=\mathfrak c$'
example_name: the matrix with incompatible diagonals
construction: base
requires: [tower-number-continuum]
lean:
  module: TopologyByExample.Theorems.AlphaProductsStrongPower
forms:
  subject: the matrix with incompatible diagonals
---
## Definition

Take a [matrix space with incompatible diagonals](../../families/paired-alpha-matrices/index.md).
For the example, assume
[the tower number equals the continuum](../../axioms/tower-number-continuum.md).
Then [$\mathfrak p=\mathfrak c$](../../theorems/tower-number-continuum-implies-p-eq-c.md).
Choose the two families of tests
[giving countable strong fan tightness in the countable power](../../theorems/alpha-4-incompatible-strong-fan.md)
and identify the two corners.

## Description

This countable Fréchet–Urysohn space has just one nonisolated point
and has [$\alpha_4$](../../families/paired-alpha-matrices/values/alpha-4.md).
Both its [square](../paired-alpha-square/index.md) and its
[countable power](../paired-alpha-power/index.md) fail $\alpha_4$.
