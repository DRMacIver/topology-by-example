---
name: 'Dispersion points in spaces of at least three points are cut points'
kind: implication
hypotheses: [has-dispersion-point, at-least-three-points]
conclusion: has-cut-point
status: lean
lean: TopologyByExample.HasDispersionPoint.hasCutPoint
cross_ids:
  pi-base: [T000579]
---
## Statement

A space with a [dispersion point](../properties/has-dispersion-point.md) and at least three points has a [cut point](../properties/has-cut-point.md).

## Proof

Removing a dispersion point leaves a totally disconnected space with at least two points. Such a space is disconnected. $\blacksquare$
