---
name: Graphs with pathless edges over spaces that are not separable
kind: transfer
operator: pathless-graph
clauses:
  - [~result.countable-chain-condition, arg1.separable]
  - [~arg1.t1, ~result.has-countable-dispersion-set, arg1.separable]
status: lean
lean: TopologyByExample.EdgeGraph.not_countableChainCondition
lean_proof: "⟨fun h ↦ by_contra fun hs ↦ by have := TopologyByExample.DenseGraph.uncountable_selected hs; exact (TopologyByExample.PathlessGraph.edgeGraph (S := TopologyByExample.DenseGraph.selected X)).not_countableChainCondition h, fun h1 h ↦ by_contra fun hs ↦ by let := h1; have := TopologyByExample.DenseGraph.uncountable_selected hs; have : Nonempty X := ⟨(Classical.arbitrary (TopologyByExample.DenseGraph.selected X)).val⟩; exact (TopologyByExample.PathlessGraph.edgeGraph (S := TopologyByExample.DenseGraph.selected X)).not_hasCountableDispersionSet h⟩"
---
## Statement

If $X$ is not [separable](../properties/separable.md), then the [graph with pathless edges](../operators/pathless-graph.md) over $X$ does not satisfy the [countable chain condition](../properties/countable-chain-condition.md). If $X$ is also a $T_1$ space, then the graph has no [countable dispersion set](../properties/has-countable-dispersion-set.md).

## Proof

Every point of $X$ is an end of edges, since $X$ is not separable. As $X$ is uncountable, there are uncountably many edges that start at a fixed point $a$. They are disjoint nonempty open sets.

Let $D$ be a countable subset of the graph. There is an edge that contains no point of $D$. The edge is locally connected and has no isolated points, as it is open in the [sine continuum network](../spaces/sine-continuum-network/index.md). So it has a connected open subset with more than one point, and $D$ is not a dispersion set. $\blacksquare$
