---
name: Separable graphs with pathless edges
kind: transfer
operator: pathless-graph
clauses:
  - [~arg1.separable, result.separable]
  - [~arg1.separable, ~arg1.sigma-compact, result.sigma-compact]
  - [~arg1.separable, ~arg1.t1, ~arg1.has-countable-dispersion-set, result.has-countable-dispersion-set]
status: lean
lean: TopologyByExample.PathlessGraph.isOpenEmbedding_edge
lean_proof: "⟨fun _ ↦ inferInstance, fun _ _ ↦ inferInstance, fun _ _ _ ↦ inferInstance⟩"
---
## Statement

For separable $X$ the [graph with pathless edges](../operators/pathless-graph.md)
is separable. It is σ-compact if $X$ is, and it has a countable dispersion
set if $X$ is $T_1$ and has a countable dispersion set.

## Proof

The graph is covered by the vertices and countably many continuous
images of the separable σ-compact model edge. For dispersion, remove a
countable dispersion set of vertices, all attachment vertices and a
countable dispersion set in each interior. Each remaining edge interior
is relatively clopen since its closure adds at most the two endpoints.
A connected subset of what remains therefore lies in one interior or
among the vertices, and has at most one point. $\blacksquare$
