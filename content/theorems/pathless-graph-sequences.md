---
name: Convergence in the graph with pathless edges
kind: transfer
operator: pathless-graph
clauses:
  - [~arg1.first-countable, result.first-countable]
  - [~result.first-countable, arg1.first-countable]
  - [~result.sequential, arg1.sequential]
  - [~result.frechet-urysohn, arg1.frechet-urysohn]
  - [~result.countable-tightness, arg1.countable-tightness]
  - [~arg1.separable, ~arg1.countable-tightness, result.countable-tightness]
status: lean
lean: TopologyByExample.PathlessGraph.sequential_seed
lean_proof: "⟨fun _ ↦ inferInstance, fun _ ↦ (TopologyByExample.PathlessGraph.isClosedEmbedding_v (S := TopologyByExample.DenseGraph.selected X)).isEmbedding.firstCountableTopology, fun _ ↦ TopologyByExample.PathlessGraph.sequential_seed (S := TopologyByExample.DenseGraph.selected X), fun _ ↦ (TopologyByExample.PathlessGraph.isClosedEmbedding_v (S := TopologyByExample.DenseGraph.selected X)).isInducing.frechetUrysohnSpace, fun _ ↦ TopologyByExample.PathlessGraph.countablyTight_seed (S := TopologyByExample.DenseGraph.selected X), fun _ _ ↦ inferInstance⟩"
---
## Statement

The [graph with pathless edges](../operators/pathless-graph.md) is
first countable exactly when $X$ is. Sequentiality, the Fréchet–Urysohn
property and countable tightness pass from the graph to $X$. For
separable $X$ countable tightness passes to the graph as well.

## Proof

The vertices form a closed subspace. A countable neighbourhood base
at a vertex and countable bases at both model endpoints give countably
many basic tubes. Edge interiors are metrizable.

For a subset of the graph, split it into vertices and interior points.
The latter part has a countable dense subset since there are only
countably many edges and each interior is second countable. For the
former part use countable tightness of $X$. $\blacksquare$
