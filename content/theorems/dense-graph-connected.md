---
name: Connectedness of the graph on a dense set
kind: transfer
operator: dense-graph
conditions: [arg1.nonempty]
clauses:
  - [result.connected]
  - [result.locally-connected]
status: lean
lean: TopologyByExample.DenseGraph.connected
lean_proof: "⟨inferInstance, inferInstance⟩"
---
## Statement

The [graph on a dense set](../operators/dense-graph.md) in a nonempty space $X$ is connected and locally connected.

## Proof

In a tube over an open set $U$, all the chosen vertices in $U$ are joined to
one another by entire edges, and each edge tail in the tube has one of these
vertices in its closure. This gives a connected subset whose closure contains
all remaining vertices in $U$. Hence the tube is connected. The whole graph is
a tube over $X$, and points inside edges have interval neighbourhoods. $\blacksquare$
