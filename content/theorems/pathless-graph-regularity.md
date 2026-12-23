---
name: Regularity properties of graphs with pathless edges
kind: transfer
operator: pathless-graph
clauses:
  - [~arg1.t1, ~arg1.completely-regular, result.completely-regular]
  - [~result.completely-regular, arg1.completely-regular]
  - [~result.regular, arg1.regular]
  - [~arg1.t1, ~arg1.semiregular, result.semiregular]
status: lean
lean: TopologyByExample.EdgeGraph.completelyRegularSpace
lean_proof: "⟨(fun h1 h ↦ by let := h1; let := h; exact (TopologyByExample.PathlessGraph.edgeGraph (S := TopologyByExample.DenseGraph.selected X)).completelyRegularSpace), (fun h ↦ by let := h; exact (TopologyByExample.PathlessGraph.edgeGraph (S := TopologyByExample.DenseGraph.selected X)).isClosedEmbedding_v.isInducing.completelyRegularSpace), (fun h ↦ by let := h; exact (TopologyByExample.PathlessGraph.edgeGraph (S := TopologyByExample.DenseGraph.selected X)).isClosedEmbedding_v.isInducing.regularSpace), (fun h1 h ↦ by let := h1; let := h; exact (TopologyByExample.PathlessGraph.edgeGraph (S := TopologyByExample.DenseGraph.selected X)).semiregularSpace)⟩"
---
## Statement

If the [graph with pathless edges](../operators/pathless-graph.md) $P_G(X)$ is [regular](../properties/regular.md) or [completely regular](../properties/completely-regular.md), then so is $X$. If $X$ is a completely regular $T_1$ space, then $P_G(X)$ is completely regular. If $X$ is a [semiregular](../properties/semiregular.md) $T_1$ space, then $P_G(X)$ is semiregular.

## Proof

Let $h$ be the [height on the edges](pathless-graph-height.md). It is continuous on each edge and takes all real values, and the tubes $T(U,r)$ that it defines form neighbourhood bases at the vertices. They are described by $h$ in the same way as in the [graph on a dense set](../operators/dense-graph.md).

The proof is that of the same result for [graphs on dense sets](dense-graph-regularity.md). It uses only this description of the tubes and the following facts: the edges are open metrizable subspaces, the vertices form [a closed copy of $X$](pathless-graph-separation.md), distinct edges are disjoint, and between any two different ends of edges there are infinitely many edges. If $X$ is separable, there are only countably many edges. $\blacksquare$
