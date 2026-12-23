---
name: Cardinality of the graph on a dense set
kind: transfer
operator: dense-graph
conditions: [arg1.nontrivial]
clauses:
  - [~arg1.t1, ~arg1.cardinality-at-most-c, result.cardinality-c]
  - [~arg1.t1, ~arg1.cardinality-2-to-c, result.cardinality-2-to-c]
  - [~arg1.t1, ~arg1.cardinality-at-most-2-to-c, result.cardinality-at-most-2-to-c]
  - [~result.cardinality-at-most-c, arg1.cardinality-at-most-c]
  - [~result.cardinality-at-most-2-to-c, arg1.cardinality-at-most-2-to-c]
status: lean
lean: TopologyByExample.EdgeGraph.cardinality
lean_proof: "⟨fun _ h ↦ ((TopologyByExample.DenseGraph.edgeGraph.cardinality Cardinal.mk_real : Cardinal.mk (TopologyByExample.DenseGraph.onDense X) = max (Cardinal.mk X) Cardinal.continuum)).trans (max_eq_right h), fun _ h ↦ ((TopologyByExample.DenseGraph.edgeGraph.cardinality Cardinal.mk_real : Cardinal.mk (TopologyByExample.DenseGraph.onDense X) = max (Cardinal.mk X) Cardinal.continuum)).trans (by rw [h]; exact max_eq_left (Cardinal.cantor _).le), fun _ h ↦ ((TopologyByExample.DenseGraph.edgeGraph.cardinality Cardinal.mk_real : Cardinal.mk (TopologyByExample.DenseGraph.onDense X) = max (Cardinal.mk X) Cardinal.continuum)).trans_le (max_le h (Cardinal.cantor _).le), fun h ↦ (Cardinal.mk_le_of_injective (TopologyByExample.DenseGraph.edgeGraph (S := TopologyByExample.DenseGraph.selected X)).isClosedEmbedding_v.injective).trans h, fun h ↦ (Cardinal.mk_le_of_injective (TopologyByExample.DenseGraph.edgeGraph (S := TopologyByExample.DenseGraph.selected X)).isClosedEmbedding_v.injective).trans h⟩"
---
## Statement

For a nontrivial $T_1$ space $X$ the [graph on a dense set](../operators/dense-graph.md) in $X$ has cardinality $\max\{|X|,\mathfrak c\}$. For every $X$ the graph has at least as many points as $X$.

## Proof

The points of $X$ are the vertices of the graph, so it has at least $|X|$ points. Each edge is a copy of the real line. If $X$ is a nontrivial $T_1$ space, then a dense subset has at least two points, and so there is at least one edge. The ends of the edges are points of $X$, and there are countably many edges for each pair of ends. So there are at most $\max\{|X|,\aleph_0\}$ edges, and the graph has at most
$$|X|+\max\{|X|,\aleph_0\}\cdot\mathfrak c=\max\{|X|,\mathfrak c\}$$
points. $\blacksquare$
