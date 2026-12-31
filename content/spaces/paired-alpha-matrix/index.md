---
name: Matrix with incompatible diagonals
family: paired-alpha-matrices
hypothesis: []
witness:
  p: TopologyByExample.Alpha.Crossed.Labels.incompatible
example: 'the matrix obtained by reserving countably many members of a labelled maximal almost-disjoint family'
example_name: the matrix with incompatible diagonals
construction: base
lean:
  module: TopologyByExample.Theorems.AlphaCrossedFan
forms:
  subject: the matrix with incompatible diagonals
---
## Definition

Take a [matrix space with incompatible diagonals](../../families/paired-alpha-matrices/index.md).
Use the two systems of tests obtained by
[reserving countably many rows in a labelled almost-disjoint family](../../theorems/alpha-4-incompatible-labelled-tests.md)
and identify the two corners.

## Description

This [countable](../../families/paired-alpha-matrices/values/countable.md)
[Fréchet–Urysohn](../../families/paired-alpha-matrices/values/frechet-urysohn.md)
space has [just one nonisolated point](../../families/paired-alpha-matrices/values/almost-discrete.md)
and has [$\alpha_4$](../../families/paired-alpha-matrices/values/alpha-4.md).
Both its [square](../paired-alpha-square/index.md) and its
[countable power](../paired-alpha-power/index.md) fail $\alpha_4$.
