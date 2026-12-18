---
name: A circle retract gives an infinite fundamental group
kind: implication
hypotheses: [t2, normal, nondegenerate, connected, locally-path-connected, dim-at-most-one, ~has-cut-point]
conclusion: ~finite-fundamental-group
status: lean
lean: TopologyByExample.PolishSpaces.not_finite_fundamental_of_no_cutPoint
---
## Statement

A nondegenerate connected locally path connected normal Hausdorff space of
[covering dimension at most one](../properties/dim-at-most-one.md) without
a [cut point](../properties/has-cut-point.md) has infinite fundamental group.

## Proof

The space [retracts onto a circle](no-cut-point-circle-retract.md).
The induced map on fundamental groups is onto the infinite cyclic group, since
the inclusion of the circle supplies a right inverse. $\blacksquare$
