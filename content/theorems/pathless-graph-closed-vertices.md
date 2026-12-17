---
name: The closed vertex set in a graph with pathless edges
kind: transfer
operator: pathless-graph
clauses:
  - [~result.second-countable, arg1.second-countable]
  - [~result.sigma-compact, arg1.sigma-compact]
status: lean
lean: TopologyByExample.PathlessGraph.isClosedEmbedding_v
lean_proof: "⟨fun _ ↦ (TopologyByExample.PathlessGraph.isClosedEmbedding_v (S := TopologyByExample.DenseGraph.selected X)).isEmbedding.secondCountableTopology, fun _ ↦ (TopologyByExample.PathlessGraph.isClosedEmbedding_v (S := TopologyByExample.DenseGraph.selected X)).sigmaCompactSpace⟩"
---
## Statement

Second countability and σ-compactness of the
[graph with pathless edges](../operators/pathless-graph.md) pass to
its closed vertex subspace $X$.
