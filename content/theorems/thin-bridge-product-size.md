---
name: Cardinality of thin bridge products
kind: transfer
operator: thin-bridge-product
conditions: [arg1.nonempty]
clauses:
  - [~arg1.cardinality-at-most-c, result.cardinality-c]
  - [~arg1.cardinality-2-to-c, result.cardinality-2-to-c]
  - [~result.cardinality-at-most-2-to-c, arg1.cardinality-at-most-2-to-c]
  - [~arg1.cardinality-at-most-2-to-c, result.cardinality-at-most-2-to-c]
  - [~result.cardinality-at-most-c, arg1.cardinality-at-most-c]
status: lean
lean: TopologyByExample.PortProduct.size
lean_proof: "⟨fun h ↦ by rw [TopologyByExample.PortProduct.size (TopologyByExample.ThinProduct.ports TopologyByExample.ThinBridgeTree.carrier) X (TopologyByExample.ThinProduct.outside TopologyByExample.ThinBridgeTree.carrier TopologyByExample.ThinBridgeTree.size) TopologyByExample.ThinBridgeTree.size, max_eq_right h], fun h ↦ by rw [TopologyByExample.PortProduct.size (TopologyByExample.ThinProduct.ports TopologyByExample.ThinBridgeTree.carrier) X (TopologyByExample.ThinProduct.outside TopologyByExample.ThinBridgeTree.carrier TopologyByExample.ThinBridgeTree.size) TopologyByExample.ThinBridgeTree.size, h, max_eq_left (Cardinal.cantor _).le], fun h ↦ by rw [TopologyByExample.PortProduct.size (TopologyByExample.ThinProduct.ports TopologyByExample.ThinBridgeTree.carrier) X (TopologyByExample.ThinProduct.outside TopologyByExample.ThinBridgeTree.carrier TopologyByExample.ThinBridgeTree.size) TopologyByExample.ThinBridgeTree.size] at h; exact (le_max_left _ _).trans h, fun h ↦ by rw [TopologyByExample.PortProduct.size (TopologyByExample.ThinProduct.ports TopologyByExample.ThinBridgeTree.carrier) X (TopologyByExample.ThinProduct.outside TopologyByExample.ThinBridgeTree.carrier TopologyByExample.ThinBridgeTree.size) TopologyByExample.ThinBridgeTree.size]; exact max_le h (Cardinal.cantor _).le, fun h ↦ by rw [TopologyByExample.PortProduct.size (TopologyByExample.ThinProduct.ports TopologyByExample.ThinBridgeTree.carrier) X (TopologyByExample.ThinProduct.outside TopologyByExample.ThinBridgeTree.carrier TopologyByExample.ThinBridgeTree.size) TopologyByExample.ThinBridgeTree.size] at h; exact (le_max_left _ _).trans h⟩"
---
## Statement

For nonempty $X$ the [thin bridge product](../operators/thin-bridge-product.md)
has cardinality $\max(|X|,\mathfrak c)$.

## Proof

The [tree has cardinality continuum](../spaces/thin-bridge-tree/cardinality-c.md).
The quotient contains a copy of the tree and an ordinary fibre of
cardinality $|X|$, and is no larger than their Cartesian product. $\blacksquare$
