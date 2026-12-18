---
name: Meagreness and compact neighbourhoods in graphs with pathless edges
kind: transfer
operator: pathless-graph
conditions: [arg1.nontrivial]
clauses:
  - [~arg1.t1, ~result.weakly-locally-compact]
  - [~arg1.t1, ~arg1.separable, ~result.second-category]
status: lean
lean: TopologyByExample.PathlessGraph.meagre
lean_proof: "⟨fun _ ↦ TopologyByExample.PathlessGraph.not_weaklyLocallyCompact, fun _ _ ↦ TopologyByExample.PathlessGraph.meagre TopologyByExample.DenseGraph.dense_selected⟩"
---
## Statement

For a nontrivial $T_1$ space $X$ the [graph with pathless edges](../operators/pathless-graph.md)
fails to be weakly locally compact. When $X$ is separable the graph is meagre.

## Proof

At a selected vertex, fix a second selected vertex. Every neighbourhood
contains points at a common interior position on all the parallel edges
to that vertex. These points form an infinite closed discrete set. Indeed,
at each vertex there is a tube missing at least one of the two vertices
and omitting that position on boundary edges. This rules out a compact
neighbourhood.

Every nonempty tube meets some edge interior since the selected vertices
are dense and the [model edge](../spaces/sine-continuum-network/index.md)
has no isolated points. The vertices are therefore nowhere dense. Each
edge interior is meagre since it is open in the meagre model edge.
For separable $X$ there are countably many such interiors. $\blacksquare$
