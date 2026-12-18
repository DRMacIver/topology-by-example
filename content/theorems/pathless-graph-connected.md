---
name: Connectedness of the graph with pathless edges
kind: transfer
operator: pathless-graph
conditions: [arg1.nonempty]
clauses:
  - [result.connected]
  - [result.locally-connected]
status: lean
lean: TopologyByExample.PathlessGraph.connected
lean_proof: "⟨inferInstance, inferInstance⟩"
---
## Statement

For every nonempty $X$ the [graph with pathless edges](../operators/pathless-graph.md)
is connected and locally connected.

## Proof

Choose connected neighbourhoods $P,Q$ of the endpoints, each missing
the other endpoint. In a nonempty tube all chosen vertices in $U$
belong to one connected component, since the graph contains a whole
connected edge between any two of them. Each piece of a boundary edge
belongs to that component too, since with its attached vertex it is a
continuous image of $P$ or $Q$. The remaining vertices in $U$ are in
its closure by density.

Taking $U=X$ gives connectedness. Local connectedness of the network
gives arbitrarily small such tubes at vertices, and also gives local
connectedness inside the open edge interiors. $\blacksquare$
