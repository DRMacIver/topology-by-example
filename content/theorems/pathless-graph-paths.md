---
name: Paths in a graph with pathless edges
kind: transfer
operator: pathless-graph
clauses:
  - [~arg1.t1, ~arg1.totally-path-disconnected, result.totally-path-disconnected]
  - [~result.totally-path-disconnected, arg1.totally-path-disconnected]
  - [~result.has-countable-dispersion-set, arg1.has-countable-dispersion-set]
status: lean
lean: TopologyByExample.PathlessGraph.pathless_seed
lean_proof: "⟨fun _ _ ↦ inferInstance, fun _ ↦ TopologyByExample.PathlessGraph.pathless_seed (S := TopologyByExample.DenseGraph.selected X), fun _ ↦ TopologyByExample.PathlessGraph.dispersion_seed (S := TopologyByExample.DenseGraph.selected X)⟩"
---
## Statement

For a $T_1$ space $X$ the [graph with pathless edges](../operators/pathless-graph.md)
is totally path disconnected if and only if $X$ is. For any $X$, total
path disconnectedness and the existence of a countable dispersion set
pass from the graph to $X$.

## Proof

Both properties pass to subspaces. Suppose $X$ is $T_1$ and a path
hits a point of an edge interior. The set of times when it hits that
point is closed. It is open too, since every such time has an interval
neighbourhood mapping into the edge interior, where every path is
constant. The set of times is therefore the entire interval. Any
nonconstant path must lie among the vertices. $\blacksquare$
