---
name: Cardinality of decorated countable metric bridge bouquets
kind: transfer
operator: decorated-countable-metric-bridge-bouquet
conditions: [arg1.nonempty]
clauses:
  - [~arg1.cardinality-at-most-c, result.cardinality-c]
  - [~arg1.cardinality-2-to-c, result.cardinality-2-to-c]
  - [~result.cardinality-at-most-2-to-c, arg1.cardinality-at-most-2-to-c]
  - [~arg1.cardinality-at-most-2-to-c, result.cardinality-at-most-2-to-c]
  - [~result.cardinality-at-most-c, arg1.cardinality-at-most-c]
status: lean
lean: TopologyByExample.PortBouquet.size
lean_proof: "⟨fun h ↦ by rw [TopologyByExample.PortBouquet.size X (TopologyByExample.LiphamBouquet.port (TopologyByExample.FanDecoration.frame TopologyByExample.MetricBridge.cRow)) TopologyByExample.MetricBridge.countableExtra_size, max_eq_right h], fun h ↦ by rw [TopologyByExample.PortBouquet.size X (TopologyByExample.LiphamBouquet.port (TopologyByExample.FanDecoration.frame TopologyByExample.MetricBridge.cRow)) TopologyByExample.MetricBridge.countableExtra_size, h, max_eq_left (Cardinal.cantor _).le], fun h ↦ by rw [TopologyByExample.PortBouquet.size X (TopologyByExample.LiphamBouquet.port (TopologyByExample.FanDecoration.frame TopologyByExample.MetricBridge.cRow)) TopologyByExample.MetricBridge.countableExtra_size] at h; exact (le_max_left _ _).trans h, fun h ↦ by rw [TopologyByExample.PortBouquet.size X (TopologyByExample.LiphamBouquet.port (TopologyByExample.FanDecoration.frame TopologyByExample.MetricBridge.cRow)) TopologyByExample.MetricBridge.countableExtra_size]; exact max_le h (Cardinal.cantor _).le, fun h ↦ by rw [TopologyByExample.PortBouquet.size X (TopologyByExample.LiphamBouquet.port (TopologyByExample.FanDecoration.frame TopologyByExample.MetricBridge.cRow)) TopologyByExample.MetricBridge.countableExtra_size] at h; exact (le_max_left _ _).trans h⟩"
---
## Statement

For nonempty $X$ the [decorated countable metric bridge bouquet](../operators/decorated-countable-metric-bridge-bouquet.md) has cardinality $\max\{|X|,\mathfrak c\}$.

## Proof

The bouquet embeds $X$ as its spine and is covered by $|X|$ copies of the model. $\blacksquare$
