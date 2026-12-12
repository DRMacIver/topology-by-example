---
name: Every cofinite-point extension is compact
kind: transfer
operator: cofinite-point
clauses:
  - [result.compact]
status: lean
lean: TopologyByExample.CofinitePoint.compactSpace
---
## Statement

The [cofinite-point extension](../operators/cofinite-point.md) $E(X)$ is
[compact](../properties/compact.md). In fact every subset containing the
new point is compact.

## Proof

In any open cover of a set containing the new point, choose a member
containing it. That member misses only finitely many points, which we
can cover individually. $\blacksquare$
