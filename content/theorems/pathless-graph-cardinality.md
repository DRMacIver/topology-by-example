---
name: Cardinality of the graph with pathless edges
kind: transfer
operator: pathless-graph
conditions: [arg1.nontrivial]
clauses:
  - [~arg1.t1, ~arg1.separable, ~arg1.cardinality-at-most-c, result.cardinality-c]
  - [~arg1.t1, ~arg1.separable, ~arg1.cardinality-2-to-c, result.cardinality-2-to-c]
  - [~result.cardinality-at-most-c, arg1.cardinality-at-most-c]
status: lean
lean: TopologyByExample.PathlessGraph.cardinality
lean_proof: "⟨fun _ _ h ↦ (TopologyByExample.PathlessGraph.cardinality.trans (max_eq_right h)), fun _ _ h ↦ by rw [TopologyByExample.PathlessGraph.cardinality, h, max_eq_left (Cardinal.cantor _).le], fun h ↦ (Cardinal.mk_le_of_injective (TopologyByExample.PathlessGraph.isClosedEmbedding_v (S := TopologyByExample.DenseGraph.selected X)).injective).trans h⟩"
---
## Statement

For a nontrivial separable $T_1$ space $X$ the
[graph with pathless edges](../operators/pathless-graph.md) has
cardinality $\max\{|X|,\mathfrak c\}$. Every graph contains its vertex set.

## Proof

There are countably many edges and at least one. The connected
separable metric model edge has cardinality continuum, since distance
from one endpoint takes every value up to the distance between the
two endpoints. Deleting those endpoints preserves cardinality. $\blacksquare$
