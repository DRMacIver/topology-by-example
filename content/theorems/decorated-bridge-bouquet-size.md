---
name: Cardinality of decorated bridge bouquets
kind: transfer
operator: decorated-bridge-bouquet
conditions: [arg1.nonempty]
clauses:
  - [~arg1.cardinality-at-most-c, result.cardinality-c]
  - [~arg1.cardinality-2-to-c, result.cardinality-2-to-c]
  - [~result.cardinality-at-most-2-to-c, arg1.cardinality-at-most-2-to-c]
  - [~arg1.cardinality-at-most-2-to-c, result.cardinality-at-most-2-to-c]
  - [~result.cardinality-at-most-c, arg1.cardinality-at-most-c]
status: lean
lean: TopologyByExample.PortBouquet.size
lean_proof: "⟨fun h ↦ by rw [TopologyByExample.PortBouquet.size X (TopologyByExample.LiphamBouquet.port (TopologyByExample.FanDecoration.frame TopologyByExample.LiphamBouquet.chosen)) (TopologyByExample.FanDecoration.size TopologyByExample.LiphamBouquet.chosen TopologyByExample.UniformBridgeTree.size), max_eq_right h], fun h ↦ by rw [TopologyByExample.PortBouquet.size X (TopologyByExample.LiphamBouquet.port (TopologyByExample.FanDecoration.frame TopologyByExample.LiphamBouquet.chosen)) (TopologyByExample.FanDecoration.size TopologyByExample.LiphamBouquet.chosen TopologyByExample.UniformBridgeTree.size), h, max_eq_left (Cardinal.cantor _).le], fun h ↦ by rw [TopologyByExample.PortBouquet.size X (TopologyByExample.LiphamBouquet.port (TopologyByExample.FanDecoration.frame TopologyByExample.LiphamBouquet.chosen)) (TopologyByExample.FanDecoration.size TopologyByExample.LiphamBouquet.chosen TopologyByExample.UniformBridgeTree.size)] at h; exact (le_max_left _ _).trans h, fun h ↦ by rw [TopologyByExample.PortBouquet.size X (TopologyByExample.LiphamBouquet.port (TopologyByExample.FanDecoration.frame TopologyByExample.LiphamBouquet.chosen)) (TopologyByExample.FanDecoration.size TopologyByExample.LiphamBouquet.chosen TopologyByExample.UniformBridgeTree.size)]; exact max_le h (Cardinal.cantor _).le, fun h ↦ by rw [TopologyByExample.PortBouquet.size X (TopologyByExample.LiphamBouquet.port (TopologyByExample.FanDecoration.frame TopologyByExample.LiphamBouquet.chosen)) (TopologyByExample.FanDecoration.size TopologyByExample.LiphamBouquet.chosen TopologyByExample.UniformBridgeTree.size)] at h; exact (le_max_left _ _).trans h⟩"
---
## Statement

For nonempty $X$ the [decorated bridge bouquet](../operators/decorated-bridge-bouquet.md)
has cardinality $\max\{|X|,\mathfrak c\}$.

## Proof

The fresh punctured fan has cardinality continuum, so the enlarged
tree still has cardinality continuum. Now count the copies as for the
[uniform bridge bouquet](uniform-bridge-bouquet-size.md). $\blacksquare$
