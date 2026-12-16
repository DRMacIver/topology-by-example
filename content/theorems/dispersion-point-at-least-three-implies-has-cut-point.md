---
name: A dispersion point cuts a space with at least three points
kind: implication
hypotheses: [has-dispersion-point, at-least-three-points]
conclusion: has-cut-point
status: lean
lean: TopologyByExample.HasDispersionPoint.hasCutPoint
---
## Statement

A space with [at least three points](../properties/at-least-three-points.md)
and a [dispersion point](../properties/has-dispersion-point.md) has a
[cut point](../properties/has-cut-point.md).

## Proof

Removing the dispersion point leaves a totally disconnected subspace
with at least two points. This subspace is disconnected, so the
dispersion point is a cut point. $\blacksquare$
