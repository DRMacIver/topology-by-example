---
name: Hereditarily Lindelöf graphs with pathless edges
kind: transfer
operator: pathless-graph
clauses:
  - [~arg1.separable, ~arg1.hereditarily-lindelof, result.hereditarily-lindelof]
status: lean
lean: TopologyByExample.PathlessGraph.hereditarilyLindelof
lean_proof: "fun _ _ ↦ TopologyByExample.PathlessGraph.hereditarilyLindelof"
---
## Statement

For separable hereditarily Lindelöf $X$ the
[graph with pathless edges](../operators/pathless-graph.md) is
hereditarily Lindelöf. Every subset is the union of its trace on
the vertices and its traces in countably many second-countable edge interiors.
