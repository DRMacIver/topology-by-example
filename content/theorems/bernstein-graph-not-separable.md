---
name: Graphs with Bernstein edges over spaces that are not separable
kind: transfer
operator: bernstein-graph
clauses:
  - [~result.countable-chain-condition, arg1.separable]
status: lean
lean: TopologyByExample.EdgeGraph.not_countableChainCondition
lean_proof: "fun h ↦ by_contra fun hs ↦ by have := TopologyByExample.DenseGraph.uncountable_selected hs; exact (TopologyByExample.DenseBernsteinGraph.edgeGraph (S := TopologyByExample.DenseGraph.selected X)).not_countableChainCondition h"
---
## Statement

If $X$ is not [separable](../properties/separable.md), then the [graph with Bernstein edges](../operators/bernstein-graph.md) over $X$ does not satisfy the [countable chain condition](../properties/countable-chain-condition.md).

## Proof

Every point of $X$ is an end of edges, since $X$ is not separable. As $X$ is uncountable, there are uncountably many edges that start at a fixed point $a$. They are disjoint nonempty open sets. $\blacksquare$
