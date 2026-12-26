---
name: A nonempty space with dense isolated points has an isolated point
kind: implication
hypotheses: [dense-isolated-points]
conditions: [nonempty]
conclusion: has-isolated-point
status: lean
lean: TopologyByExample.DenseIsolatedPoints.hasIsolatedPoint
---
## Statement

A nonempty space with a [dense set of isolated points](../properties/dense-isolated-points.md)
[has an isolated point](../properties/has-isolated-point.md).

## Proof

The whole space is a nonempty open set, so it meets the set of isolated
points. $\blacksquare$
