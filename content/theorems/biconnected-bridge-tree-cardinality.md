---
name: Cardinality of ultrafilter bridge trees
kind: transfer
operator: biconnected-bridge-tree
clauses:
  - [~arg1.cardinality-at-most-c, result.cardinality-c]
  - [~arg1.cardinality-2-to-c, result.cardinality-2-to-c]
  - [~result.cardinality-at-most-2-to-c, arg1.cardinality-at-most-2-to-c]
  - [~arg1.cardinality-at-most-2-to-c, result.cardinality-at-most-2-to-c]
  - [~result.cardinality-at-most-c, arg1.cardinality-at-most-c]
status: lean
lean: TopologyByExample.BiconnectedBridgeTree.cardinality_eq_max
lean_proof: "⟨TopologyByExample.BiconnectedBridgeTree.cardinality_eq_continuum, TopologyByExample.BiconnectedBridgeTree.cardinality_eq_two_pow_continuum, fun h ↦ by rw [TopologyByExample.BiconnectedBridgeTree.cardinality_eq_max] at h; exact (le_max_left _ _).trans h, fun h ↦ by rw [TopologyByExample.BiconnectedBridgeTree.cardinality_eq_max]; exact max_le h (Cardinal.cantor _).le, fun h ↦ by rw [TopologyByExample.BiconnectedBridgeTree.cardinality_eq_max] at h; exact (le_max_left _ _).trans h⟩"
---
## Statement

The [ultrafilter bridge tree](../operators/biconnected-bridge-tree.md) over $X$ has cardinality
$\max\{|X|,\mathfrak c\}$.
