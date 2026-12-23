---
name: Point-finite and locally finite refinements in graphs with pathless edges
kind: transfer
operator: pathless-graph
clauses:
  - [~arg1.metacompact, result.metacompact]
  - [~result.metacompact, arg1.metacompact]
  - [~arg1.countably-metacompact, result.countably-metacompact]
  - [~result.countably-metacompact, arg1.countably-metacompact]
  - [~arg1.countably-paracompact, result.countably-paracompact]
  - [~result.countably-paracompact, arg1.countably-paracompact]
  - [~arg1.paracompact, result.paracompact]
  - [~result.paracompact, arg1.paracompact]
status: lean
lean: TopologyByExample.EdgeGraph.metacompactSpace
lean_proof: "⟨(fun h ↦ by let := h; exact (TopologyByExample.PathlessGraph.edgeGraph (S := TopologyByExample.DenseGraph.selected X)).metacompactSpace), (fun h ↦ by let := h; exact (TopologyByExample.PathlessGraph.edgeGraph (S := TopologyByExample.DenseGraph.selected X)).isClosedEmbedding_v.metacompactSpace), (fun h ↦ by let := h; exact (TopologyByExample.PathlessGraph.edgeGraph (S := TopologyByExample.DenseGraph.selected X)).countablyMetacompactSpace), (fun h ↦ by let := h; exact (TopologyByExample.PathlessGraph.edgeGraph (S := TopologyByExample.DenseGraph.selected X)).isClosedEmbedding_v.countablyMetacompactSpace), (fun h ↦ by let := h; exact (TopologyByExample.PathlessGraph.edgeGraph (S := TopologyByExample.DenseGraph.selected X)).countablyParacompactSpace), (fun h ↦ by let := h; exact (TopologyByExample.PathlessGraph.edgeGraph (S := TopologyByExample.DenseGraph.selected X)).isClosedEmbedding_v.countablyParacompactSpace), (fun h ↦ by let := h; exact (TopologyByExample.PathlessGraph.edgeGraph (S := TopologyByExample.DenseGraph.selected X)).paracompactSpace), (fun h ↦ by let := h; exact (TopologyByExample.PathlessGraph.edgeGraph (S := TopologyByExample.DenseGraph.selected X)).isClosedEmbedding_v.paracompactSpace)⟩"
---
## Statement

The [graph with pathless edges](../operators/pathless-graph.md) $P_G(X)$ is [metacompact](../properties/metacompact.md), [countably metacompact](../properties/countably-metacompact.md), [paracompact](../properties/paracompact.md) or [countably paracompact](../properties/countably-paracompact.md) if and only if $X$ is.

## Proof

Let $h$ be the [height on the edges](pathless-graph-height.md). It is continuous on each edge and takes all real values, and the tubes $T(U,r)$ that it defines form neighbourhood bases at the vertices. They are described by $h$ in the same way as in the [graph on a dense set](../operators/dense-graph.md).

The proof is that of the same result for [graphs on dense sets](dense-graph-refinements.md). It uses only this description of the tubes and the following facts: the edges are open metrizable subspaces, the vertices form [a closed copy of $X$](pathless-graph-separation.md), distinct edges are disjoint, and between any two different ends of edges there are infinitely many edges. If $X$ is separable, there are only countably many edges. $\blacksquare$
