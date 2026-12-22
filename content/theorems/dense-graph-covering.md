---
name: Separable graphs on dense sets
kind: transfer
operator: dense-graph
clauses:
  - [~arg1.separable, result.separable]
  - [~arg1.separable, ~arg1.sigma-compact, result.sigma-compact]
  - [~arg1.separable, ~arg1.t1, ~arg1.has-countable-dispersion-set, result.has-countable-dispersion-set]
status: lean
lean: TopologyByExample.DenseGraph.isOpenEmbedding_edge
lean_proof: "⟨fun _ ↦ inferInstance, fun _ _ ↦ inferInstance, fun _ _ _ ↦ inferInstance⟩"
---
## Statement

For separable $X$ the [graph on a dense set](../operators/dense-graph.md) in $X$ is separable and is σ-compact whenever $X$ is.
If $X$ is also $T_1$ and has a countable dispersion set, so does its graph.

## Proof

Only countably many real lines are added to $X$. Enlarge a countable dispersion set
in $X$ by all points with rational coordinate on each open edge. In the complement,
every point on an edge lies in arbitrarily small relatively clopen intervals bounded
by deleted rational points. A nontrivial connected subset must therefore lie among
the remaining vertices, which are totally disconnected. $\blacksquare$
