---
name: 'Noetherian $\alpha_{2}$ matrix'
family: closed-alpha-matrices
hypothesis: [two]
witness:
  m: TopologyByExample.Alpha.NoethMatrix.model TopologyByExample.Alpha.Matrix.two TopologyByExample.Alpha.NoethMatrix.suitable_two required_pos_tower_2d_number_2d_continuum
witness_proofs:
  two: TopologyByExample.Alpha.NoethMatrix.model_plan TopologyByExample.Alpha.Matrix.two TopologyByExample.Alpha.NoethMatrix.suitable_two required_pos_tower_2d_number_2d_continuum
example: 'the Noetherian matrix with the ultrafilter test within each row and the finiteness test on the exceptional indices'
example_name: 'the Noetherian $\alpha_{2}$ matrix'
order: 2
construction: base
requires: [tower-number-continuum]
lean:
  module: TopologyByExample.Spaces.AlphaProductsNoethMatrixSpace
forms:
  subject: 'the Noetherian $\alpha_{2}$ matrix'
---
## Definition

Assume [the tower number equals the continuum](../../axioms/tower-number-continuum.md).
In the [Noetherian matrix family](../../families/closed-alpha-matrices/index.md),
use the ultrafilter test within each row and the finiteness test on the exceptional indices.
Set $P=\alpha_{2}$ and $Q=\alpha_{1.5}$.
Any set meeting each row finitely has no exceptional rows and so
belongs to this ideal. Choose the
[blocks for the ideal](../../families/closed-alpha-matrices/results/tests.md)
using [$\mathfrak p=\mathfrak c$](../../theorems/tower-number-continuum-implies-p-eq-c.md).

## Description

This [countable](../../families/closed-alpha-matrices/values/countable.md)
[$T_1$](../../families/closed-alpha-matrices/values/t1.md) space is
[hyperconnected](../../families/closed-alpha-matrices/values/hyperconnected.md)
and [Fréchet–Urysohn](../../families/closed-alpha-matrices/values/frechet-urysohn.md).
It [has $\alpha_{2}$](../../families/closed-alpha-matrices/values/two-alpha-2.md)
and [fails $\alpha_{1.5}$](../../families/closed-alpha-matrices/values/two-alpha-1-5.md).
The same horizontal rows witness this failure at every point.
