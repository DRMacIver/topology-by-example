---
name: Separation in graphs with Bernstein edges
kind: transfer
operator: bernstein-graph
clauses:
  - [~arg1.t1, result.t1]
  - [~arg1.t1, ~arg1.regular, result.regular]
  - [~result.completely-normal, arg1.completely-normal]
  - [~result.perfectly-normal, arg1.perfectly-normal]
status: lean
lean: TopologyByExample.DenseBernsteinGraph.isClosedEmbedding_v
lean_proof: "⟨fun _ ↦ inferInstance, fun _ _ ↦ inferInstance, fun _ ↦ (TopologyByExample.DenseBernsteinGraph.isClosedEmbedding_v (S := TopologyByExample.DenseGraph.selected X)).isInducing.completelyNormalSpace, fun _ ↦ (TopologyByExample.DenseBernsteinGraph.isClosedEmbedding_v (S := TopologyByExample.DenseGraph.selected X)).isInducing.perfectlyNormalSpace⟩"
---
## Statement

The [graph with Bernstein edges](../operators/bernstein-graph.md) preserves $T_1$ and takes regular $T_1$ spaces to regular spaces.
Complete normality and perfect normality pass from the graph to the original space,
which embeds as the closed set of vertices.

## Proof

Every edge is open and the vertices form a closed copy of $X$.
A closed subset of one edge contained in a band $|t|\le n$ is
closed in the graph when $X$ is T₁. At any vertex choose a
neighbourhood excluding at least one of the endpoints and take a
tube with $r>n$. This proves closedness of singletons on edges.
Vertex singletons are closed in the closed vertex set.

For regular $X$ one can shrink neighbourhoods inside a single
open edge using regularity there, taking the closure within a
bounded band. At a vertex use the continuous projection to the
[regular graph on a dense set](dense-graph-separation.md). Each
tube is an inverse image there, so a closed neighbourhood inside
the corresponding tube pulls back to one inside the given tube.
Complete and perfect normality are hereditary. $\blacksquare$
