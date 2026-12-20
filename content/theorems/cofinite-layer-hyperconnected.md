---
name: 'Every cofinite layer extension is hyperconnected'
kind: transfer
operator: cofinite-layer
clauses:
  - [result.hyperconnected]
status: lean
lean: TopologyByExample.CofiniteLayer.hyperconnected
---
## Statement

The [cofinite layer extension](../operators/cofinite-layer.md) of any
space is [hyperconnected](../properties/hyperconnected.md).

## Proof

Each of two nonempty open sets misses only finitely many points of the
infinite added layer, so some point of that layer belongs to both. $\blacksquare$
