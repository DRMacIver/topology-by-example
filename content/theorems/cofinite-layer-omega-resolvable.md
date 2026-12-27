---
name: "Cofinite layer extensions are ω-resolvable"
kind: transfer
operator: cofinite-layer
clauses:
  - [result.omega-resolvable]
status: lean
lean: TopologyByExample.CofiniteLayer.omegaResolvable
---
## Statement

Every [cofinite layer extension](../operators/cofinite-layer.md)
is [ω-resolvable](../properties/omega-resolvable.md).

## Proof

Choose countably many pairwise disjoint infinite subsets of the
new layer. Each is dense because a nonempty open set omits only
finitely many points of this layer. $\blacksquare$
