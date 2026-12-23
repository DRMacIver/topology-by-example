---
name: Regularity properties of graphs with Bernstein edges
kind: transfer
operator: bernstein-graph
clauses:
  - [~arg1.t1, ~arg1.completely-regular, result.completely-regular]
  - [~result.completely-regular, arg1.completely-regular]
  - [~result.regular, arg1.regular]
  - [~arg1.t1, ~arg1.semiregular, result.semiregular]
status: lean
lean: TopologyByExample.EdgeGraph.completelyRegularSpace
lean_proof: "⟨(fun h1 h ↦ by let := h1; let := h; exact (TopologyByExample.DenseBernsteinGraph.edgeGraph (S := TopologyByExample.DenseGraph.selected X)).completelyRegularSpace), (fun h ↦ by let := h; exact (TopologyByExample.DenseBernsteinGraph.edgeGraph (S := TopologyByExample.DenseGraph.selected X)).isClosedEmbedding_v.isInducing.completelyRegularSpace), (fun h ↦ by let := h; exact (TopologyByExample.DenseBernsteinGraph.edgeGraph (S := TopologyByExample.DenseGraph.selected X)).isClosedEmbedding_v.isInducing.regularSpace), (fun h1 h ↦ by let := h1; let := h; exact (TopologyByExample.DenseBernsteinGraph.edgeGraph (S := TopologyByExample.DenseGraph.selected X)).semiregularSpace)⟩"
---
## Statement

If the [graph with Bernstein edges](../operators/bernstein-graph.md) $G_B(X)$ is [regular](../properties/regular.md) or [completely regular](../properties/completely-regular.md), then so is $X$. If $X$ is a completely regular $T_1$ space, then $G_B(X)$ is completely regular. If $X$ is a [semiregular](../properties/semiregular.md) $T_1$ space, then $G_B(X)$ is semiregular.

## Proof

For a point $z=(t,s)$ of an edge let $h(z)=t$. This function is continuous on each edge and takes all real values, since [Bernstein's connected set $B$ meets every vertical line](../spaces/bernstein-connected-set/results/meets-continua.md). The [tubes](../operators/bernstein-graph.md) over open sets with bounds $r>0$ are described by $h$ in the same way as in the [graph on a dense set](../operators/dense-graph.md).

The proof is that of the same result for [graphs on dense sets](dense-graph-regularity.md). It uses only this description of the tubes and the following facts: the edges are open metrizable subspaces, the vertices form [a closed copy of $X$](bernstein-graph-separation.md), distinct edges are disjoint, and between any two different ends of edges there are infinitely many edges. If $X$ is separable, there are only countably many edges. $\blacksquare$
