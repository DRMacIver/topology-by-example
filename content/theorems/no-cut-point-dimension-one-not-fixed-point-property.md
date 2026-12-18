---
name: A circle retract gives a fixed-point-free map
kind: implication
hypotheses: [t2, normal, nondegenerate, connected, locally-path-connected, dim-at-most-one, ~has-cut-point]
conclusion: ~fixed-point-property
status: lean
lean: TopologyByExample.PolishSpaces.not_fixedPointProperty_of_no_cutPoint
---
## Statement

A nondegenerate connected locally path connected normal Hausdorff space of
[covering dimension at most one](../properties/dim-at-most-one.md) without
a [cut point](../properties/has-cut-point.md) fails the
[fixed-point property](../properties/fixed-point-property.md).

## Proof

Choose a [retraction onto a circle](no-cut-point-circle-retract.md) and follow
it by the antipodal map of that circle. The composite maps the whole space
into the circle and moves every point of the circle. $\blacksquare$
