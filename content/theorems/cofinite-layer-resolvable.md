---
name: 'Cofinite layer extensions are resolvable'
kind: transfer
operator: cofinite-layer
clauses:
  - [result.resolvable]
status: lean
lean: TopologyByExample.CofiniteLayer.resolvable
---
## Statement

Every [cofinite layer extension](../operators/cofinite-layer.md) is
[resolvable](../properties/resolvable.md).

## Proof

Every infinite subset of the added layer is dense, since each
nonempty open set omits only finitely many of the added points. The odd
and even terms of a sequence of distinct added points give two disjoint
dense sets. $\blacksquare$
