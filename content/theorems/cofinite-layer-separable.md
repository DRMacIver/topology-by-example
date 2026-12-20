---
name: 'Every cofinite layer extension is separable'
kind: transfer
operator: cofinite-layer
clauses:
  - [result.separable]
status: lean
lean: TopologyByExample.CofiniteLayer.separable
---
## Statement

The [cofinite layer extension](../operators/cofinite-layer.md) of any
space is [separable](../properties/separable.md).

## Proof

Choose a countably infinite subset of the added layer. Every nonempty
open set contains all but finitely many points of this subset, so it
is dense. $\blacksquare$
