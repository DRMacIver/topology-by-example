---
name: 'Failure of countable pseudocharacter in cofinite layer extensions'
kind: transfer
operator: cofinite-layer
clauses:
  - [~result.gdelta-points]
status: lean
lean: TopologyByExample.CofiniteLayer.not_gdeltaPoints
---
## Statement

No [cofinite layer extension](../operators/cofinite-layer.md) has
[$G_\delta$ points](../properties/gdelta-points.md).

## Proof

Any countable intersection of nonempty open sets omits only countably
many points of the uncountable added layer. In particular no such
intersection is a singleton. $\blacksquare$
