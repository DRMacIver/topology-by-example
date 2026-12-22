---
name: Lindelöfness of graphs with pathless edges
kind: transfer
operator: pathless-graph
clauses:
  - [~arg1.separable, ~arg1.lindelof, result.lindelof]
  - [~result.lindelof, arg1.lindelof]
  - [~result.hereditarily-lindelof, arg1.hereditarily-lindelof]
status: lean
lean: TopologyByExample.PathlessGraph.isClosedEmbedding_v
lean_proof: "⟨fun _ _ ↦ inferInstance, fun _ ↦ (TopologyByExample.PathlessGraph.isClosedEmbedding_v (S := TopologyByExample.DenseGraph.selected X)).LindelofSpace, fun _ ↦ HereditarilyLindelofSpace.of_forall_isOpen fun s _ ↦ (TopologyByExample.PathlessGraph.isClosedEmbedding_v (S := TopologyByExample.DenseGraph.selected X)).isEmbedding.isLindelof_iff.mpr (HereditarilyLindelofSpace.isLindelof _)⟩"
---
## Statement

For a separable Lindelöf space $X$ the [graph with pathless edges](../operators/pathless-graph.md)
is Lindelöf, since the vertices and countably many second-countable edge
interiors cover it. Lindelöfness and hereditary Lindelöfness pass from
any such graph to its closed vertex subspace.
