---
name: Separable and Lindelöf graphs with Bernstein edges
kind: transfer
operator: bernstein-graph
clauses:
  - [~arg1.separable, result.separable]
  - [~arg1.separable, ~arg1.lindelof, result.lindelof]
status: lean
lean: TopologyByExample.DenseBernsteinGraph.univ_eq
lean_proof: "⟨fun _ ↦ inferInstance, fun _ _ ↦ inferInstance⟩"
---
## Statement

The [graph with Bernstein edges](../operators/bernstein-graph.md) over a separable space $X$ is separable. If $X$ is
also Lindelöf, so is the graph.

## Proof

The vertex set and countably many second-countable edges cover
the graph. Countable unions preserve separability and Lindelöfness. $\blacksquare$
