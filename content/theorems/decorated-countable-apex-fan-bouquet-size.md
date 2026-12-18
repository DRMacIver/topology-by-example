---
name: Cardinality of decorated countable-apex fan bouquets
kind: transfer
operator: decorated-countable-apex-fan-bouquet
conditions: [arg1.nonempty]
clauses:
  - [~arg1.cardinality-at-most-c, result.cardinality-c]
  - [~arg1.cardinality-2-to-c, result.cardinality-2-to-c]
  - [~result.cardinality-at-most-2-to-c, arg1.cardinality-at-most-2-to-c]
  - [~arg1.cardinality-at-most-2-to-c, result.cardinality-at-most-2-to-c]
  - [~result.cardinality-at-most-c, arg1.cardinality-at-most-c]
status: lean
lean: TopologyByExample.PortBouquet.size
lean_proof: "⟨fun h ↦ by rw [TopologyByExample.PortBouquet.size X (TopologyByExample.LiphamBouquet.port (TopologyByExample.FanDecoration.frame TopologyByExample.CountableFanTree.row)) TopologyByExample.CountableFanTree.extra_size, max_eq_right h], fun h ↦ by rw [TopologyByExample.PortBouquet.size X (TopologyByExample.LiphamBouquet.port (TopologyByExample.FanDecoration.frame TopologyByExample.CountableFanTree.row)) TopologyByExample.CountableFanTree.extra_size, h, max_eq_left (Cardinal.cantor _).le], fun h ↦ by rw [TopologyByExample.PortBouquet.size X (TopologyByExample.LiphamBouquet.port (TopologyByExample.FanDecoration.frame TopologyByExample.CountableFanTree.row)) TopologyByExample.CountableFanTree.extra_size] at h; exact (le_max_left _ _).trans h, fun h ↦ by rw [TopologyByExample.PortBouquet.size X (TopologyByExample.LiphamBouquet.port (TopologyByExample.FanDecoration.frame TopologyByExample.CountableFanTree.row)) TopologyByExample.CountableFanTree.extra_size]; exact max_le h (Cardinal.cantor _).le, fun h ↦ by rw [TopologyByExample.PortBouquet.size X (TopologyByExample.LiphamBouquet.port (TopologyByExample.FanDecoration.frame TopologyByExample.CountableFanTree.row)) TopologyByExample.CountableFanTree.extra_size] at h; exact (le_max_left _ _).trans h⟩"
---
## Statement

For nonempty $X$ the [decorated countable-apex fan bouquet](../operators/decorated-countable-apex-fan-bouquet.md)
has cardinality $\max\{|X|,\mathfrak c\}$.

## Proof

The bouquet contains $X$ and a copy of the decorated tree, which has the same size as the [tree](../spaces/countable-apex-fan-tree/cardinality-c.md).
It is covered by $|X|$ copies of the decorated tree. $\blacksquare$
