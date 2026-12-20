---
name: 'The countable chain condition for cofinite layer extensions'
kind: transfer
operator: cofinite-layer
clauses:
  - [result.countable-chain-condition]
status: lean
lean: TopologyByExample.CofiniteLayer.ccc
---
## Statement

The [cofinite layer extension](../operators/cofinite-layer.md) of any
space satisfies the [countable chain condition](../properties/countable-chain-condition.md).

## Proof

The extension is [hyperconnected](cofinite-layer-hyperconnected.md).
Thus a disjoint family of nonempty open sets has
[at most one member](hyperconnected-implies-countable-chain-condition.md). $\blacksquare$
