---
name: Second countability and σ-compactness of the vertex set
kind: transfer
operator: dense-graph
clauses:
  - [~result.second-countable, arg1.second-countable]
  - [~result.sigma-compact, arg1.sigma-compact]
status: lean
lean: TopologyByExample.DenseGraph.isClosedEmbedding_v
lean_proof: "⟨fun _ ↦ (TopologyByExample.DenseGraph.isClosedEmbedding_v (S := TopologyByExample.DenseGraph.selected X)).isEmbedding.secondCountableTopology, fun _ ↦ (TopologyByExample.DenseGraph.isClosedEmbedding_v (S := TopologyByExample.DenseGraph.selected X)).sigmaCompactSpace⟩"
---
## Statement

Second countability and σ-compactness pass from the
[graph on a dense set](../operators/dense-graph.md) to its closed vertex
subspace. For σ-compactness, intersect a countable compact cover with
the vertex set.
