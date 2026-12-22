---
name: Cardinality of the graph with pathless edges
kind: transfer
operator: pathless-graph
conditions: [arg1.nontrivial]
clauses:
  - [~arg1.t1, ~arg1.cardinality-at-most-c, result.cardinality-c]
  - [~arg1.t1, ~arg1.cardinality-2-to-c, result.cardinality-2-to-c]
  - [~arg1.t1, ~arg1.cardinality-at-most-2-to-c, result.cardinality-at-most-2-to-c]
  - [~result.cardinality-at-most-c, arg1.cardinality-at-most-c]
  - [~result.cardinality-at-most-2-to-c, arg1.cardinality-at-most-2-to-c]
status: lean
lean: TopologyByExample.EdgeGraph.cardinality
lean_proof: "⟨fun _ h ↦ ((TopologyByExample.PathlessGraph.edgeGraph.cardinality TopologyByExample.PathlessGraph.edge_card : Cardinal.mk (TopologyByExample.PathlessGraph.onDense X) = max (Cardinal.mk X) Cardinal.continuum)).trans (max_eq_right h), fun _ h ↦ ((TopologyByExample.PathlessGraph.edgeGraph.cardinality TopologyByExample.PathlessGraph.edge_card : Cardinal.mk (TopologyByExample.PathlessGraph.onDense X) = max (Cardinal.mk X) Cardinal.continuum)).trans (by rw [h]; exact max_eq_left (Cardinal.cantor _).le), fun _ h ↦ ((TopologyByExample.PathlessGraph.edgeGraph.cardinality TopologyByExample.PathlessGraph.edge_card : Cardinal.mk (TopologyByExample.PathlessGraph.onDense X) = max (Cardinal.mk X) Cardinal.continuum)).trans_le (max_le h (Cardinal.cantor _).le), fun h ↦ (Cardinal.mk_le_of_injective (TopologyByExample.PathlessGraph.edgeGraph (S := TopologyByExample.DenseGraph.selected X)).isClosedEmbedding_v.injective).trans h, fun h ↦ (Cardinal.mk_le_of_injective (TopologyByExample.PathlessGraph.edgeGraph (S := TopologyByExample.DenseGraph.selected X)).isClosedEmbedding_v.injective).trans h⟩"
---
## Statement

For a nontrivial $T_1$ space $X$ the [graph with pathless edges](../operators/pathless-graph.md) over $X$ has cardinality $\max\{|X|,\mathfrak c\}$. For every $X$ the graph has at least as many points as $X$.

## Proof

The points of $X$ are the vertices of the graph, so it has at least $|X|$ points. Each edge is a copy of $E\setminus\{p,q\}$, where $E$ is the [sine continuum network](../spaces/sine-continuum-network/index.md). This set has cardinality $\mathfrak c$. Indeed, it is separable and metrizable, so it has at most $\mathfrak c$ points, and the [height](pathless-graph-height.md) takes all real values on it. If $X$ is a nontrivial $T_1$ space, then a dense subset has at least two points, and so there is at least one edge. The ends of the edges are points of $X$, and there are countably many edges for each pair of ends. So there are at most $\max\{|X|,\aleph_0\}$ edges, and the graph has at most
$$|X|+\max\{|X|,\aleph_0\}\cdot\mathfrak c=\max\{|X|,\mathfrak c\}$$
points. $\blacksquare$
