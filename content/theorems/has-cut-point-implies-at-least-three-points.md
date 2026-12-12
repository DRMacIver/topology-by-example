---
name: A space with a cut point has at least three points
kind: implication
hypotheses: [has-cut-point]
conclusion: at-least-three-points
status: lean
lean: TopologyByExample.SmallCardinalities.three_of_hasCutPoint
cross_ids:
  pi-base: [T000558]
---
## Statement

A space with a [cut point](../properties/has-cut-point.md) has
[at least three points](../properties/at-least-three-points.md).

## Proof

Deleting the cut point leaves a disconnected space. A separation of this
space gives two disjoint nonempty sets, so a point from each together with
the cut point gives three distinct points. $\blacksquare$
