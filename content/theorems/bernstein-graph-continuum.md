---
name: Graphs with Bernstein edges on continuum many vertices
kind: transfer
operator: bernstein-graph
clauses:
  - [~arg1.t1, ~arg1.separable, ~arg1.cardinality-c, result.cardinality-c]
status: lean
lean: TopologyByExample.DenseBernsteinGraph.card_continuum
lean_proof: "fun _ _ h ↦ TopologyByExample.DenseBernsteinGraph.card_continuum h"
---
## Statement

The [graph with Bernstein edges](../operators/bernstein-graph.md) over a separable T₁ space of cardinality $\mathfrak c$ has cardinality $\mathfrak c$.

## Proof

This follows from the [cardinality formula](bernstein-graph-cardinality.md). $\blacksquare$
