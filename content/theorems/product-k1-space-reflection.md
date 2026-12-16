---
name: 'Compact coherence passes to nonempty factors'
kind: transfer
operator: product
lean_universe: shared
conditions: [arg1.nonempty, arg2.nonempty]
clauses:
  - [~result.k1-space, arg1.k1-space]
  - [~result.k1-space, arg2.k1-space]
status: lean
lean: TopologyByExample.CompactTests.coherent_factors
lean_proof: "⟨fun h ↦ (TopologyByExample.CompactTests.coherent_factors h).1, fun h ↦ (TopologyByExample.CompactTests.coherent_factors h).2⟩"
---
## Statement

If a nonempty [product](../operators/product.md) is a
[$k_1$-space](../properties/k1-space.md), so is each factor.

## Proof

Choose a point of the other factor to give the projection a continuous
section. Apply [inheritance by retracts](retract-k1.md). $\blacksquare$
