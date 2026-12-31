---
name: '$\alpha_{3}$ matrix with Fréchet–Urysohn countable power'
family: power-alpha-matrices
hypothesis: [three]
witness:
  m: TopologyByExample.Alpha.PowerMatrices.model TopologyByExample.Alpha.Matrix.three required_pos_tower_2d_number_2d_continuum
witness_proofs:
  three: TopologyByExample.Alpha.PowerMatrices.model_plan TopologyByExample.Alpha.Matrix.three required_pos_tower_2d_number_2d_continuum
example: 'the matrix with the finiteness test within each row and the ultrafilter test on the exceptional indices'
example_name: 'the $\alpha_{3}$ matrix with Fréchet–Urysohn countable power'
order: 3
construction: base
requires: [tower-number-continuum]
lean:
  module: TopologyByExample.Theorems.AlphaProductsTestSpace
forms:
  subject: 'the $\alpha_{3}$ matrix with Fréchet–Urysohn countable power'
---
## Definition

Assume [the tower number equals the continuum](../../axioms/tower-number-continuum.md).
In the [matrix family](../../families/power-alpha-matrices/index.md),
use the finiteness test within each row and the ultrafilter test on the exceptional indices.
Set $P=\alpha_{3}$ and $Q=\alpha_{2}$ and choose the
[tests for this ideal](../../families/power-alpha-matrices/results/tests.md)
using [$\mathfrak p=\mathfrak c$](../../theorems/tower-number-continuum-implies-p-eq-c.md).

## Description

The matrix [has $\alpha_{3}$](../../families/power-alpha-matrices/values/three-alpha-3.md)
and [fails $\alpha_{2}$](../../families/power-alpha-matrices/values/three-alpha-2.md).
Its [countable power](../alpha-3-matrix-power/index.md) is Fréchet–Urysohn.
