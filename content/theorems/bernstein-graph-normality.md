---
name: Normality properties of graphs with Bernstein edges
kind: transfer
operator: bernstein-graph
clauses:
  - [~arg1.normal, result.normal]
  - [~result.normal, arg1.normal]
  - [~arg1.completely-normal, result.completely-normal]
  - [~arg1.separable, ~arg1.t1, ~arg1.perfectly-normal, result.perfectly-normal]
status: lean
lean: TopologyByExample.EdgeGraph.completelyNormalSpace
lean_proof: "⟨(fun h ↦ by let := h; exact (TopologyByExample.DenseBernsteinGraph.edgeGraph (S := TopologyByExample.DenseGraph.selected X)).normalSpace), (fun h ↦ by let := h; exact (TopologyByExample.DenseBernsteinGraph.edgeGraph (S := TopologyByExample.DenseGraph.selected X)).isClosedEmbedding_v.normalSpace), (fun h ↦ by let := h; exact (TopologyByExample.DenseBernsteinGraph.edgeGraph (S := TopologyByExample.DenseGraph.selected X)).completelyNormalSpace), (fun h1 h2 h ↦ by let := h1; let := h2; let := h; exact (TopologyByExample.DenseBernsteinGraph.edgeGraph (S := TopologyByExample.DenseGraph.selected X)).perfectlyNormalSpace)⟩"
---
## Statement

The [graph with Bernstein edges](../operators/bernstein-graph.md) $G_B(X)$ is [normal](../properties/normal.md) if and only if $X$ is. If $X$ is [completely normal](../properties/completely-normal.md), then so is $G_B(X)$. If $X$ is a [separable](../properties/separable.md) [perfectly normal](../properties/perfectly-normal.md) $T_1$ space, then $G_B(X)$ is perfectly normal.

## Proof

For a point $z=(t,s)$ of an edge let $h(z)=t$. This function is continuous on each edge and takes all real values, since [Bernstein's connected set $B$ meets every vertical line](../spaces/bernstein-connected-set/results/meets-continua.md). The [tubes](../operators/bernstein-graph.md) over open sets with bounds $r>0$ are described by $h$ in the same way as in the [graph on a dense set](../operators/dense-graph.md).

The proofs are those of the same results for [graphs on dense sets](dense-graph-normality.md), together with the proof that [the graph on a dense set in a normal space is normal](dense-graph-normal.md), where the interval $(t-1,t+1)$ around a point of an edge is replaced by the set of all points $w$ of the edge with $|h(w)-h(z)|<1$. They use only this description of the tubes and the following facts: the edges are open metrizable subspaces, the vertices form [a closed copy of $X$](bernstein-graph-separation.md), distinct edges are disjoint, and between any two different ends of edges there are infinitely many edges. If $X$ is separable, there are only countably many edges. $\blacksquare$
