---
name: 'Connected pseudocompact extension of the matrix with two ultrafilter tests'
family: circle-matrix-extensions
hypothesis: [half]
witness:
  X: 'TopologyByExample.Alpha.PowerMatrices.Point (TopologyByExample.Alpha.Torus.Branch.upper required_pos_tower_2d_number_2d_continuum)'
  h: 'TopologyByExample.Alpha.Torus.Branch.separation required_pos_tower_2d_number_2d_continuum'
witness_proofs:
  half: '⟨TopologyByExample.Alpha.Torus.Branch.positive required_pos_tower_2d_number_2d_continuum, TopologyByExample.Alpha.Torus.Branch.negative required_pos_tower_2d_number_2d_continuum⟩'
example: 'the extension of the countable matrix with two ultrafilter tests'
example_name: 'the connected extension of the matrix with two ultrafilter tests'
order: 1
construction: base
requires: [tower-number-continuum]
lean:
  module: TopologyByExample.Spaces.AlphaTwoTorusBranch
forms:
  subject: 'the connected extension of the matrix with two ultrafilter tests'
---
## Definition

Assume [the tower number equals the continuum](../../axioms/tower-number-continuum.md).
Use the [matrix with two ultrafilter tests](../power-matrix-alpha-1-5/index.md)
as $X$ in the [circle matrix extension](../../families/circle-matrix-extensions/index.md).
The input [has $\alpha_{1.5}$](../../families/power-alpha-matrices/values/half-alpha-1-5.md)
and [fails $\alpha_1$](../../families/power-alpha-matrices/values/half-alpha-1.md).

## Description

The extension is
[connected](../../families/circle-matrix-extensions/values/connected.md)
and [pseudocompact](../../families/circle-matrix-extensions/values/pseudocompact.md).
It [has $\alpha_{1.5}$](../../families/circle-matrix-extensions/values/half-alpha-1-5.md)
and [fails $\alpha_1$](../../families/circle-matrix-extensions/values/half-alpha-1.md).
All [compact subsets](../../families/circle-matrix-extensions/values/compact-sets-countable.md)
are countable.
