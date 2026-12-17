---
name: Cardinality of countable-apex fan bouquets
kind: transfer
operator: countable-apex-fan-bouquet
conditions: [arg1.nonempty]
clauses:
  - [~arg1.cardinality-at-most-c, result.cardinality-c]
  - [~arg1.cardinality-2-to-c, result.cardinality-2-to-c]
  - [~result.cardinality-at-most-2-to-c, arg1.cardinality-at-most-2-to-c]
  - [~arg1.cardinality-at-most-2-to-c, result.cardinality-at-most-2-to-c]
  - [~result.cardinality-at-most-c, arg1.cardinality-at-most-c]
status: lean
lean: TopologyByExample.PortBouquet.size
lean_proof: "⟨fun h ↦ by rw [TopologyByExample.PortBouquet.size X (TopologyByExample.LiphamBouquet.port TopologyByExample.CountableFanTree.frame) TopologyByExample.CountableFanTree.size, max_eq_right h], fun h ↦ by rw [TopologyByExample.PortBouquet.size X (TopologyByExample.LiphamBouquet.port TopologyByExample.CountableFanTree.frame) TopologyByExample.CountableFanTree.size, h, max_eq_left (Cardinal.cantor _).le], fun h ↦ by rw [TopologyByExample.PortBouquet.size X (TopologyByExample.LiphamBouquet.port TopologyByExample.CountableFanTree.frame) TopologyByExample.CountableFanTree.size] at h; exact (le_max_left _ _).trans h, fun h ↦ by rw [TopologyByExample.PortBouquet.size X (TopologyByExample.LiphamBouquet.port TopologyByExample.CountableFanTree.frame) TopologyByExample.CountableFanTree.size]; exact max_le h (Cardinal.cantor _).le, fun h ↦ by rw [TopologyByExample.PortBouquet.size X (TopologyByExample.LiphamBouquet.port TopologyByExample.CountableFanTree.frame) TopologyByExample.CountableFanTree.size] at h; exact (le_max_left _ _).trans h⟩"
---
## Statement

For nonempty $X$ the [countable-apex fan bouquet](../operators/countable-apex-fan-bouquet.md)
has cardinality $\max\{|X|,\mathfrak c\}$.

## Proof

The bouquet contains $X$ and a copy of the [tree](../spaces/countable-apex-fan-tree/cardinality-c.md).
It is covered by $|X|$ copies of that tree. $\blacksquare$
