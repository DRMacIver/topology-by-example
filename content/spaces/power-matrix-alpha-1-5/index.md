---
name: '$\alpha_{1.5}$ matrix with Fréchet–Urysohn countable power'
family: power-alpha-matrices
hypothesis: [half]
witness:
  m: TopologyByExample.Alpha.PowerMatrices.model TopologyByExample.Alpha.Matrix.half required_pos_tower_2d_number_2d_continuum
witness_proofs:
  half: TopologyByExample.Alpha.PowerMatrices.model_plan TopologyByExample.Alpha.Matrix.half required_pos_tower_2d_number_2d_continuum
example: 'the matrix with the ultrafilter test both within each row and on the exceptional indices'
example_name: 'the $\alpha_{1.5}$ matrix with Fréchet–Urysohn countable power'
order: 1
construction: base
requires: [tower-number-continuum]
lean:
  module: TopologyByExample.Theorems.AlphaProductsTestSpace
forms:
  subject: 'the $\alpha_{1.5}$ matrix with Fréchet–Urysohn countable power'
---
## Definition

Assume [the tower number equals the continuum](../../axioms/tower-number-continuum.md).
In the [matrix family](../../families/power-alpha-matrices/index.md),
use the ultrafilter test both within each row and on the exceptional indices.
Set $P=\alpha_{1.5}$ and $Q=\alpha_{1}$ and choose the
[tests for this ideal](../../families/power-alpha-matrices/results/tests.md)
using [$\mathfrak p=\mathfrak c$](../../theorems/tower-number-continuum-implies-p-eq-c.md).

## Description

The matrix [has $\alpha_{1.5}$](../../families/power-alpha-matrices/values/half-alpha-1-5.md)
and [fails $\alpha_{1}$](../../families/power-alpha-matrices/values/half-alpha-1.md).
Its [countable power](../alpha-1-5-matrix-power/index.md) is Fréchet–Urysohn.
