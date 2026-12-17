---
name: Separation in graphs on dense sets
kind: transfer
operator: dense-graph
clauses:
  - [~arg1.t1, result.t1]
  - [~arg1.t1, ~arg1.regular, result.regular]
  - [~result.completely-normal, arg1.completely-normal]
  - [~result.perfectly-normal, arg1.perfectly-normal]
status: lean
lean: TopologyByExample.DenseGraph.isClosedEmbedding_v
lean_proof: "⟨fun _ ↦ inferInstance, fun _ _ ↦ inferInstance, fun _ ↦ (TopologyByExample.DenseGraph.isClosedEmbedding_v (S := TopologyByExample.DenseGraph.selected X)).isInducing.completelyNormalSpace, fun _ ↦ (TopologyByExample.DenseGraph.isClosedEmbedding_v (S := TopologyByExample.DenseGraph.selected X)).isInducing.perfectlyNormalSpace⟩"
---
## Statement

The [graph on a dense set](../operators/dense-graph.md) preserves $T_1$ and takes regular $T_1$ spaces to regular spaces.
Complete normality and perfect normality pass from the graph to the original space,
which embeds as the closed set of vertices.
