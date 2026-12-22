---
name: Cardinality of uniform bridge bouquets
kind: transfer
operator: uniform-bridge-bouquet
conditions: [arg1.nonempty]
clauses:
  - [~arg1.cardinality-at-most-c, result.cardinality-c]
  - [~arg1.cardinality-2-to-c, result.cardinality-2-to-c]
  - [~result.cardinality-at-most-2-to-c, arg1.cardinality-at-most-2-to-c]
  - [~arg1.cardinality-at-most-2-to-c, result.cardinality-at-most-2-to-c]
  - [~result.cardinality-at-most-c, arg1.cardinality-at-most-c]
status: lean
lean: TopologyByExample.PortBouquet.size
lean_proof: "⟨fun h ↦ by rw [TopologyByExample.PortBouquet.size X (TopologyByExample.LiphamBouquet.port TopologyByExample.LiphamBouquet.uniform) TopologyByExample.UniformBridgeTree.size, max_eq_right h], fun h ↦ by rw [TopologyByExample.PortBouquet.size X (TopologyByExample.LiphamBouquet.port TopologyByExample.LiphamBouquet.uniform) TopologyByExample.UniformBridgeTree.size, h, max_eq_left (Cardinal.cantor _).le], fun h ↦ by rw [TopologyByExample.PortBouquet.size X (TopologyByExample.LiphamBouquet.port TopologyByExample.LiphamBouquet.uniform) TopologyByExample.UniformBridgeTree.size] at h; exact (le_max_left _ _).trans h, fun h ↦ by rw [TopologyByExample.PortBouquet.size X (TopologyByExample.LiphamBouquet.port TopologyByExample.LiphamBouquet.uniform) TopologyByExample.UniformBridgeTree.size]; exact max_le h (Cardinal.cantor _).le, fun h ↦ by rw [TopologyByExample.PortBouquet.size X (TopologyByExample.LiphamBouquet.port TopologyByExample.LiphamBouquet.uniform) TopologyByExample.UniformBridgeTree.size] at h; exact (le_max_left _ _).trans h⟩"
---
## Statement

For nonempty $X$ the [uniform bridge bouquet](../operators/uniform-bridge-bouquet.md)
has cardinality $\max\{|X|,\mathfrak c\}$.

## Proof

The bouquet contains $X$ and a copy of the [tree](../spaces/uniform-bridge-tree/cardinality-c.md).
It is covered by $|X|$ copies of that tree. $\blacksquare$
