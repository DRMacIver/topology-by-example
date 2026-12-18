---
name: Convergence in the graph on a dense set
kind: transfer
operator: dense-graph
clauses:
  - [~arg1.first-countable, result.first-countable]
  - [~result.first-countable, arg1.first-countable]
  - [~result.sequential, arg1.sequential]
  - [~result.frechet-urysohn, arg1.frechet-urysohn]
  - [~result.countable-tightness, arg1.countable-tightness]
  - [~arg1.separable, ~arg1.countable-tightness, result.countable-tightness]
status: lean
lean: TopologyByExample.DenseGraph.sequential_seed
lean_proof: "⟨fun _ ↦ inferInstance, fun _ ↦ (TopologyByExample.DenseGraph.isClosedEmbedding_v (S := TopologyByExample.DenseGraph.selected X)).isEmbedding.firstCountableTopology, fun _ ↦ TopologyByExample.DenseGraph.sequential_seed (S := TopologyByExample.DenseGraph.selected X), fun _ ↦ (TopologyByExample.DenseGraph.isClosedEmbedding_v (S := TopologyByExample.DenseGraph.selected X)).isInducing.frechetUrysohnSpace, fun _ ↦ TopologyByExample.DenseGraph.countablyTight_seed (S := TopologyByExample.DenseGraph.selected X), fun _ _ ↦ inferInstance⟩"
---
## Statement

The [graph on a dense set](../operators/dense-graph.md) in $X$ is first countable if and only if $X$ is.
Sequentiality, the Fréchet–Urysohn property and countable tightness pass from
the graph to $X$. For separable $X$ countable tightness passes to the graph as well.
