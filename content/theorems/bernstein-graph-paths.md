---
name: Paths in graphs with Bernstein edges
kind: transfer
operator: bernstein-graph
clauses:
  - [~arg1.t1, ~arg1.totally-path-disconnected, result.totally-path-disconnected]
status: lean
lean: TopologyByExample.DenseBernsteinGraph.isOpenEmbedding_edge
lean_proof: "fun _ _ ↦ inferInstance"
---
## Statement

The [graph with Bernstein edges](../operators/bernstein-graph.md) over a totally path disconnected T₁ space is totally path disconnected.

## Proof

If a path meets an open edge, the inverse image of the point reached
there is closed by the [T₁ property](bernstein-graph-separation.md).
It is open as well, since around each parameter in this inverse image
there is an interval mapped into the edge, and every path in $B$
is constant. Hence the path is constant. A path missing all the edges
lies in the vertex set and is constant by hypothesis. $\blacksquare$
