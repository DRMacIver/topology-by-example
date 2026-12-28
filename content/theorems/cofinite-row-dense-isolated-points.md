---
name: Dense isolated points in cofinite row extensions
kind: transfer
operator: cofinite-row
clauses:
  - [result.dense-isolated-points]
status: lean
lean: TopologyByExample.CofiniteRow.denseIsolatedPoints
---
## Statement

Every [cofinite row extension](../operators/cofinite-row.md)
has [dense isolated points](../properties/dense-isolated-points.md).

## Proof

Every point of the row is isolated. Each neighbourhood of an
original point contains all but finitely many points of the row,
so the row is dense. $\blacksquare$
