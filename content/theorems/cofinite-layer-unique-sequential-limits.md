---
name: 'A common convergent sequence in a cofinite layer extension'
kind: transfer
operator: cofinite-layer
clauses:
  - [~result.unique-sequential-limits]
status: lean
lean: TopologyByExample.CofiniteLayer.not_uniqueSequentialLimits
---
## Statement

No [cofinite layer extension](../operators/cofinite-layer.md) has
[unique sequential limits](../properties/unique-sequential-limits.md).

## Proof

A sequence of distinct added points converges to every point since
each nonempty open set misses only finitely many of its terms. In
particular it converges to two distinct added points. $\blacksquare$
