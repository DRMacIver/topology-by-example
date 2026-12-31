---
name: 'Noetherian $\alpha_{1.5}$ matrix'
family: closed-alpha-matrices
hypothesis: [half]
witness:
  m: TopologyByExample.Alpha.NoethMatrix.model TopologyByExample.Alpha.Matrix.half TopologyByExample.Alpha.NoethMatrix.suitable_half required_pos_tower_2d_number_2d_continuum
witness_proofs:
  half: TopologyByExample.Alpha.NoethMatrix.model_plan TopologyByExample.Alpha.Matrix.half TopologyByExample.Alpha.NoethMatrix.suitable_half required_pos_tower_2d_number_2d_continuum
example: 'the Noetherian matrix with the ultrafilter test both within each row and on the exceptional indices'
example_name: 'the Noetherian $\alpha_{1.5}$ matrix'
order: 1
construction: base
requires: [tower-number-continuum]
lean:
  module: TopologyByExample.Spaces.AlphaProductsNoethMatrixSpace
forms:
  subject: 'the Noetherian $\alpha_{1.5}$ matrix'
---
## Definition

Assume [the tower number equals the continuum](../../axioms/tower-number-continuum.md).
In the [Noetherian matrix family](../../families/closed-alpha-matrices/index.md),
use the ultrafilter test both within each row and on the exceptional indices.
Set $P=\alpha_{1.5}$ and $Q=\alpha_{1}$.
Any set meeting each row finitely has no exceptional rows and so
belongs to this ideal. Choose the
[blocks for the ideal](../../families/closed-alpha-matrices/results/tests.md)
using [$\mathfrak p=\mathfrak c$](../../theorems/tower-number-continuum-implies-p-eq-c.md).

## Description

This [countable](../../families/closed-alpha-matrices/values/countable.md)
[$T_1$](../../families/closed-alpha-matrices/values/t1.md) space is
[hyperconnected](../../families/closed-alpha-matrices/values/hyperconnected.md)
and [Fréchet–Urysohn](../../families/closed-alpha-matrices/values/frechet-urysohn.md).
It [has $\alpha_{1.5}$](../../families/closed-alpha-matrices/values/half-alpha-1-5.md)
and [fails $\alpha_{1}$](../../families/closed-alpha-matrices/values/half-alpha-1.md).
The same horizontal rows witness this failure at every point.
