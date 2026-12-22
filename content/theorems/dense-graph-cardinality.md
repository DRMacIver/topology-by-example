---
name: Cardinality of the graph on a dense set
kind: transfer
operator: dense-graph
conditions: [arg1.nontrivial]
clauses:
  - [~arg1.t1, ~arg1.separable, ~arg1.cardinality-at-most-c, result.cardinality-c]
  - [~arg1.t1, ~arg1.separable, ~arg1.cardinality-2-to-c, result.cardinality-2-to-c]
  - [~result.cardinality-at-most-c, arg1.cardinality-at-most-c]
status: lean
lean: TopologyByExample.DenseGraph.cardinality
lean_proof: "⟨fun _ _ h ↦ (TopologyByExample.DenseGraph.cardinality.trans (max_eq_right h)), fun _ _ h ↦ by rw [TopologyByExample.DenseGraph.cardinality, h, max_eq_left (Cardinal.cantor _).le], fun h ↦ (Cardinal.mk_le_of_injective (TopologyByExample.DenseGraph.isClosedEmbedding_v (S := TopologyByExample.DenseGraph.selected X)).injective).trans h⟩"
---
## Statement

For nontrivial separable $T_1$ spaces $X$, the [graph on a dense set](../operators/dense-graph.md) in $X$ has cardinality
$\max\{|X|,\mathfrak c\}$. For every nontrivial $X$ the graph has at least
as many points as $X$.
