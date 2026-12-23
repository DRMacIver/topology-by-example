---
name: Graphs with Bernstein edges are not pseudocompact
kind: transfer
operator: bernstein-graph
conditions: [arg1.nontrivial]
clauses:
  - [~arg1.t1, ~result.pseudocompact]
status: lean
lean: TopologyByExample.DenseBernsteinGraph.not_pseudocompactSpace
lean_proof: "fun h ↦ by let := h; exact TopologyByExample.DenseBernsteinGraph.not_pseudocompactSpace"
---
## Statement

If $X$ is a $T_1$ space with more than one point, then the [graph with Bernstein edges](../operators/bernstein-graph.md) $G_B(X)$ is not [pseudocompact](../properties/pseudocompact.md).

## Proof

For a point $z=(t,s)$ of an edge let $h(z)=t$. This function is continuous on each edge and takes all real values, since [Bernstein's connected set $B$ meets every vertical line](../spaces/bernstein-connected-set/results/meets-continua.md). The [tubes](../operators/bernstein-graph.md) over open sets with bounds $r>0$ are described by $h$ in the same way as in the [graph on a dense set](../operators/dense-graph.md).

The proof is that of the same result for [graphs on dense sets](dense-graph-unbounded-functions.md). It uses only this description of the tubes and the following facts: the edges are open metrizable subspaces, the vertices form [a closed copy of $X$](bernstein-graph-separation.md), distinct edges are disjoint, and between any two different ends of edges there are infinitely many edges. If $X$ is separable, there are only countably many edges. $\blacksquare$
