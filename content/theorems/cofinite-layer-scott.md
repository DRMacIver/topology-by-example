---
name: 'The cofinite layer extension fails to have the Scott topology'
kind: transfer
operator: cofinite-layer
clauses:
  - [~result.scott]
status: lean
lean: TopologyByExample.CofiniteLayer.not_scottTopologySpace
---
## Statement

No [cofinite layer extension](../operators/cofinite-layer.md) has the
[Scott topology](../properties/scott.md).

## Proof

An added point $y$ is
[comparable only to itself](cofinite-layer-saturated-trace.md)
in the specialisation preorder. Hence $\{y\}$ is upward closed, and a
nonempty directed set with supremum $y$ can only be $\{y\}$. Thus this
singleton is Scott-open. It is not open in the extension, since it misses
infinitely many points of the added layer. $\blacksquare$
