---
name: Hereditarily Lindelöf graphs on dense sets
kind: transfer
operator: dense-graph
clauses:
  - [~arg1.separable, ~arg1.hereditarily-lindelof, result.hereditarily-lindelof]
status: lean
lean: TopologyByExample.DenseGraph.hereditarilyLindelof
lean_proof: "fun _ _ ↦ TopologyByExample.DenseGraph.hereditarilyLindelof"
---
## Statement

The [graph on a dense set](../operators/dense-graph.md) in a separable
hereditarily Lindelöf space is hereditarily Lindelöf.

## Proof

Each subspace is covered by its trace on the vertices and its traces on the
countably many open edges. All these traces are Lindelöf. $\blacksquare$
