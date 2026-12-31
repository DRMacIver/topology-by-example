---
name: 'Half-space charts for locally path connected locally orderable spaces'
kind: implication
hypotheses: [locally-orderable, locally-path-connected]
conclusion: locally-euclidean-half-space
status: lean
lean: TopologyByExample.LocallyOrderableSpace.variableHalfSpace
---
## Statement

A [locally orderable](../properties/locally-orderable.md),
[locally path connected](../properties/locally-path-connected.md)
space is [locally a Euclidean half-space](../properties/locally-euclidean-half-space.md).

## Proof

The components are open, so they inherit local path connectedness and
[local orderability](locally-orderable-regular-open-components-imply-locally-connected.md).
A singleton component itself gives the zero-dimensional chart.

Every point has a Hausdorff neighbourhood, so singletons are closed.
Consequently an isolated point of a component would be clopen in it
and would exhaust it. The nonsingleton components therefore have no
isolated points, so they admit
[half-line charts](locally-orderable-locally-path-connected-not-has-isolated-point-implies-locally-half-line.md).
These are charts in the whole space since the components are open,
and only dimensions zero and one occur.
$\blacksquare$
