---
name: Point-finite and locally finite refinements in graphs with Bernstein edges
kind: transfer
operator: bernstein-graph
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
lean_proof: "⟨(fun h ↦ by let := h; exact (TopologyByExample.DenseBernsteinGraph.edgeGraph (S := TopologyByExample.DenseGraph.selected X)).metacompactSpace), (fun h ↦ by let := h; exact (TopologyByExample.DenseBernsteinGraph.edgeGraph (S := TopologyByExample.DenseGraph.selected X)).isClosedEmbedding_v.metacompactSpace), (fun h ↦ by let := h; exact (TopologyByExample.DenseBernsteinGraph.edgeGraph (S := TopologyByExample.DenseGraph.selected X)).countablyMetacompactSpace), (fun h ↦ by let := h; exact (TopologyByExample.DenseBernsteinGraph.edgeGraph (S := TopologyByExample.DenseGraph.selected X)).isClosedEmbedding_v.countablyMetacompactSpace), (fun h ↦ by let := h; exact (TopologyByExample.DenseBernsteinGraph.edgeGraph (S := TopologyByExample.DenseGraph.selected X)).countablyParacompactSpace), (fun h ↦ by let := h; exact (TopologyByExample.DenseBernsteinGraph.edgeGraph (S := TopologyByExample.DenseGraph.selected X)).isClosedEmbedding_v.countablyParacompactSpace), (fun h ↦ by let := h; exact (TopologyByExample.DenseBernsteinGraph.edgeGraph (S := TopologyByExample.DenseGraph.selected X)).paracompactSpace), (fun h ↦ by let := h; exact (TopologyByExample.DenseBernsteinGraph.edgeGraph (S := TopologyByExample.DenseGraph.selected X)).isClosedEmbedding_v.paracompactSpace)⟩"
---
## Statement

The [graph with Bernstein edges](../operators/bernstein-graph.md) $G_B(X)$ is [metacompact](../properties/metacompact.md), [countably metacompact](../properties/countably-metacompact.md), [paracompact](../properties/paracompact.md) or [countably paracompact](../properties/countably-paracompact.md) if and only if $X$ is.

## Proof

For a point $z=(t,s)$ of an edge let $h(z)=t$. This function is continuous on each edge and takes all real values, since [Bernstein's connected set $B$ meets every vertical line](../spaces/bernstein-connected-set/results/meets-continua.md). The [tubes](../operators/bernstein-graph.md) over open sets with bounds $r>0$ are described by $h$ in the same way as in the [graph on a dense set](../operators/dense-graph.md).

The proof is that of the same result for [graphs on dense sets](dense-graph-refinements.md). It uses only this description of the tubes and the following facts: the edges are open metrizable subspaces, the vertices form [a closed copy of $X$](bernstein-graph-separation.md), distinct edges are disjoint, and between any two different ends of edges there are infinitely many edges. If $X$ is separable, there are only countably many edges. $\blacksquare$
