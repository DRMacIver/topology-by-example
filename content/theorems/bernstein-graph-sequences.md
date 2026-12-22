---
name: Convergence in the graph with Bernstein edges
kind: transfer
operator: bernstein-graph
clauses:
  - [~arg1.first-countable, result.first-countable]
  - [~result.first-countable, arg1.first-countable]
  - [~result.sequential, arg1.sequential]
  - [~result.frechet-urysohn, arg1.frechet-urysohn]
  - [~result.countable-tightness, arg1.countable-tightness]
  - [~arg1.separable, ~arg1.countable-tightness, result.countable-tightness]
status: lean
lean: TopologyByExample.DenseBernsteinGraph.sequential_seed
lean_proof: "⟨fun _ ↦ inferInstance, fun _ ↦ (TopologyByExample.DenseBernsteinGraph.isClosedEmbedding_v (S := TopologyByExample.DenseGraph.selected X)).isEmbedding.firstCountableTopology, fun _ ↦ TopologyByExample.DenseBernsteinGraph.sequential_seed (S := TopologyByExample.DenseGraph.selected X), fun _ ↦ (TopologyByExample.DenseBernsteinGraph.isClosedEmbedding_v (S := TopologyByExample.DenseGraph.selected X)).isInducing.frechetUrysohnSpace, fun _ ↦ TopologyByExample.DenseBernsteinGraph.countablyTight_seed (S := TopologyByExample.DenseGraph.selected X), fun _ _ ↦ inferInstance⟩"
---
## Statement

The [graph with Bernstein edges](../operators/bernstein-graph.md) in $X$ is first countable if and only if $X$ is.
Sequentiality, the Fréchet–Urysohn property and countable tightness pass from
the graph to $X$. For separable $X$ countable tightness passes to the graph as well.

## Proof

At each vertex take tubes over a countable base in $X$, with
positive integral cutoffs. The edges are first countable. In the
other direction, the vertices form a closed copy of $X$, and each
property in question passes to closed subspaces.

When $X$ is separable there are countably many edges. For a subset
$A$ of the graph choose a countable dense subset of its trace on each
edge and take their union. The closure of this countable subset
contains all points in the closure of the part of $A$ off the
vertices. For the remaining closure points use countable tightness
of the closed vertex set. $\blacksquare$
