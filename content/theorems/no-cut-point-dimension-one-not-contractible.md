---
name: A circle retract obstructs contractibility
kind: implication
hypotheses: [t2, normal, nondegenerate, connected, locally-path-connected, dim-at-most-one, ~has-cut-point]
conclusion: ~contractible
status: lean
lean: TopologyByExample.PolishSpaces.not_contractible_of_no_cutPoint
---
## Statement

A nondegenerate connected locally path connected normal Hausdorff space of
[covering dimension at most one](../properties/dim-at-most-one.md) without
a [cut point](../properties/has-cut-point.md) is not contractible.

## Proof

The [circle is a retract](no-cut-point-circle-retract.md). Restricting a
contraction to the circle and composing with the retraction would contract
the circle, which is [impossible](../spaces/circle/contractible.md).
$\blacksquare$
