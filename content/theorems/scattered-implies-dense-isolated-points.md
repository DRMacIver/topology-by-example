---
name: 'Scattered spaces have dense isolated points'
kind: implication
hypotheses: [scattered]
conclusion: dense-isolated-points
status: lean
lean: TopologyByExample.DenseIsolatedPoints.of_scattered
---
## Statement

A [scattered](../properties/scattered.md) space has a
[dense set of isolated points](../properties/dense-isolated-points.md).

## Proof

Every nonempty open set $U$ has an isolated point in its subspace topology.
Since $U$ is open, this point is isolated in the whole space. $\blacksquare$
