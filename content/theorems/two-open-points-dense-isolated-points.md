---
name: Isolated points are dense after adjoining two open points
kind: transfer
operator: two-open-points
clauses:
  - [result.dense-isolated-points]
status: lean
lean: TopologyByExample.TwoOpenPoints.denseIsolated
---
## Statement

The [extension by two isolated points](../operators/two-open-points.md)
of any space has a
[dense set of isolated points](../properties/dense-isolated-points.md).

## Proof

Every nonempty open set meets the added pair, since any open
set containing an original point contains both added points.
Each added singleton is open. $\blacksquare$
