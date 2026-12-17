---
name: Paths to limits of vertices in a graph on a dense set
kind: transfer
operator: dense-graph
clauses:
  - [~arg1.frechet-urysohn, result.locally-path-connected]
status: lean
lean: TopologyByExample.DenseGraph.locallyPathConnected_frechet
lean_proof: "fun _ ↦ TopologyByExample.DenseGraph.locallyPathConnected_frechet"
---
## Statement

The [graph on a dense set](../operators/dense-graph.md) in a Fréchet–Urysohn
space is locally path connected.

## Proof

Consider a tube over an open set $U$. Each vertex $x$ of the tube is the
limit of a sequence of chosen vertices in $U$. On each interval $[n,n+1]$
follow an edge between the corresponding consecutive terms, staying still
when the terms coincide. This path tends to $x$ at infinity. Indeed each
tube about $x$ eventually contains both ends of every traversed edge, so
it contains the entire edge. Reparametrising the ray and adding its limit
joins $x$ to a chosen vertex within the original tube.

The chosen vertices in $U$ are joined to one another by whole edges in the
tube, and every edge point in the tube can be joined to one of them along
the edge. Thus the tube is path connected. Points inside edges have interval
neighbourhoods. $\blacksquare$
