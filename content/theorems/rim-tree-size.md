---
name: Cardinality of rim trees
kind: transfer
operator: rim-tree
clauses:
  - [~arg1.cardinality-at-most-c, result.cardinality-c]
  - [~arg1.cardinality-2-to-c, result.cardinality-2-to-c]
  - [~result.cardinality-at-most-2-to-c, arg1.cardinality-at-most-2-to-c]
  - [~arg1.cardinality-at-most-2-to-c, result.cardinality-at-most-2-to-c]
  - [~result.cardinality-at-most-c, arg1.cardinality-at-most-c]
status: lean
lean: TopologyByExample.RimTree.size
lean_proof: "⟨fun h ↦ by rw [TopologyByExample.RimTree.size, max_eq_right h], fun h ↦ by rw [TopologyByExample.RimTree.size, h, max_eq_left (Cardinal.cantor _).le], fun h ↦ by rw [TopologyByExample.RimTree.size] at h; exact (le_max_left _ _).trans h, fun h ↦ by rw [TopologyByExample.RimTree.size]; exact max_le h (Cardinal.cantor _).le, fun h ↦ by rw [TopologyByExample.RimTree.size] at h; exact (le_max_left _ _).trans h⟩"
---
## Statement

The [rim tree](../operators/rim-tree.md) has cardinality
$\max\{|X|,\mathfrak c\}$.

## Proof

The full tree [has this cardinality](biconnected-bridge-tree-cardinality.md)
since the extra fan has size at most continuum. The rim tree contains
$X$ and all the children of an apex, of which there are continuum many.
$\blacksquare$
