---
name: Countable bases and Lindelöf graphs with Bernstein edges
kind: transfer
operator: bernstein-graph
clauses:
  - [~arg1.second-countable, result.second-countable]
  - [~result.second-countable, arg1.second-countable]
  - [~result.lindelof, arg1.lindelof]
status: lean
lean: TopologyByExample.EdgeGraph.secondCountableTopology
lean_proof: "⟨(fun h ↦ by let := h; exact (TopologyByExample.DenseBernsteinGraph.edgeGraph (S := TopologyByExample.DenseGraph.selected X)).secondCountableTopology), (fun h ↦ by let := h; exact (TopologyByExample.DenseBernsteinGraph.edgeGraph (S := TopologyByExample.DenseGraph.selected X)).isClosedEmbedding_v.isEmbedding.secondCountableTopology), (fun h ↦ by let := h; exact (TopologyByExample.DenseBernsteinGraph.edgeGraph (S := TopologyByExample.DenseGraph.selected X)).isClosedEmbedding_v.LindelofSpace)⟩"
---
## Statement

The [graph with Bernstein edges](../operators/bernstein-graph.md) $G_B(X)$ is [second countable](../properties/second-countable.md) if and only if $X$ is. If $G_B(X)$ is [Lindelöf](../properties/lindelof.md), then so is $X$.

## Proof

The space $X$ is [a closed subspace of $G_B(X)$](bernstein-graph-separation.md). Second countability passes to subspaces, and the Lindelöf property passes to closed subspaces.

*A countable base.* Let $X$ be second countable. Then $X$ is separable, so the graph has only countably many edges. Let $\mathcal B$ be a countable base of $X$. The tubes over the members of $\mathcal B$ with bounds $1,2,3,\dots$, together with countable bases of the edges, form a countable family of open sets. The edges are open, and each neighbourhood of a vertex $x$ contains a tube over some open set $U\ni x$ with some bound $r$, and hence the tube over a member of $\mathcal B$ with a bound $n\ge r$. So this family is a base. $\blacksquare$
