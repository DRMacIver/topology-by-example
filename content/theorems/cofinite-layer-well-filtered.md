---
name: 'No cofinite layer extension is well-filtered'
kind: transfer
operator: cofinite-layer
clauses:
  - [~result.well-filtered]
status: lean
lean: TopologyByExample.CofiniteLayer.not_wellFilteredSpace
---
## Statement

No [cofinite layer extension](../operators/cofinite-layer.md) is
[well-filtered](../properties/well-filtered.md).

## Proof

Take all cofinite subsets of the added layer. They are open and hence
saturated, and they are [compact](cofinite-layer-compact-trace.md).
The family is closed under finite nonempty intersections and is thus
filtered. Its intersection is empty, although none of its members is
empty. This violates well-filteredness with the empty open set. $\blacksquare$
