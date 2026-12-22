---
name: Separation of points in graphs with pathless edges
kind: transfer
operator: pathless-graph
clauses:
  - [~arg1.t2, result.t2]
  - [~result.t2, arg1.t2]
  - [~arg1.urysohn, result.urysohn]
  - [~result.urysohn, arg1.urysohn]
  - [~arg1.t1, ~arg1.functionally-hausdorff, result.functionally-hausdorff]
  - [~result.functionally-hausdorff, arg1.functionally-hausdorff]
status: lean
lean: TopologyByExample.EdgeGraph.t2Space
lean_proof: "⟨(fun h ↦ by let := h; exact (TopologyByExample.PathlessGraph.edgeGraph (S := TopologyByExample.DenseGraph.selected X)).t2Space), (fun h ↦ by let := h; exact (TopologyByExample.PathlessGraph.edgeGraph (S := TopologyByExample.DenseGraph.selected X)).isClosedEmbedding_v.isEmbedding.t2Space), (fun h ↦ by let := h; exact (TopologyByExample.PathlessGraph.edgeGraph (S := TopologyByExample.DenseGraph.selected X)).t25Space), (fun h ↦ by let := h; exact T25Space.of_injective_continuous (TopologyByExample.PathlessGraph.edgeGraph (S := TopologyByExample.DenseGraph.selected X)).isClosedEmbedding_v.injective (TopologyByExample.PathlessGraph.edgeGraph (S := TopologyByExample.DenseGraph.selected X)).isClosedEmbedding_v.continuous), (fun h1 h ↦ by let := h1; let := h; exact (TopologyByExample.PathlessGraph.edgeGraph (S := TopologyByExample.DenseGraph.selected X)).functionallyHausdorffSpace), (fun h ↦ by let := h; exact TopologyByExample.FunctionallyHausdorffSpace.of_injective_continuous (TopologyByExample.PathlessGraph.edgeGraph (S := TopologyByExample.DenseGraph.selected X)).isClosedEmbedding_v.injective (TopologyByExample.PathlessGraph.edgeGraph (S := TopologyByExample.DenseGraph.selected X)).isClosedEmbedding_v.continuous)⟩"
---
## Statement

The [graph with pathless edges](../operators/pathless-graph.md) $P_G(X)$ is [Hausdorff](../properties/t2.md), [Urysohn](../properties/urysohn.md) or [functionally Hausdorff](../properties/functionally-hausdorff.md) if and only if $X$ is.

## Proof

Let $h$ be the [height on the edges](pathless-graph-height.md). It is continuous on each edge and takes all real values, and the tubes $T(U,r)$ that it defines form neighbourhood bases at the vertices. They are described by $h$ in the same way as in the [graph on a dense set](../operators/dense-graph.md).

The proof is that of the same result for [graphs on dense sets](dense-graph-hausdorff-separation.md). It uses only this description of the tubes and the following facts: the edges are open metrizable subspaces, the vertices form [a closed copy of $X$](pathless-graph-separation.md), distinct edges are disjoint, and between any two different ends of edges there are infinitely many edges. If $X$ is separable, there are only countably many edges. $\blacksquare$
