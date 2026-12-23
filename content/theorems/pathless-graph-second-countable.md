---
name: Second countable graphs with pathless edges
kind: transfer
operator: pathless-graph
clauses:
  - [~arg1.second-countable, result.second-countable]
status: lean
lean: TopologyByExample.EdgeGraph.secondCountableTopology
lean_proof: "fun h ↦ by let := h; exact (TopologyByExample.PathlessGraph.edgeGraph (S := TopologyByExample.DenseGraph.selected X)).secondCountableTopology"
---
## Statement

If $X$ is [second countable](../properties/second-countable.md), then so is the [graph with pathless edges](../operators/pathless-graph.md) $P_G(X)$.

## Proof

Let $h$ be the [height on the edges](pathless-graph-height.md). For an open set $U\subseteq X$ and $r>0$ the tube $T(U,r)$ is an open set, and these tubes form neighbourhood bases at the vertices.

*A countable base.* Let $X$ be second countable. Then $X$ is separable, so the graph has only countably many edges. Let $\mathcal B$ be a countable base of $X$. The tubes over the members of $\mathcal B$ with bounds $1,2,3,\dots$, together with countable bases of the edges, form a countable family of open sets. The edges are open, and each neighbourhood of a vertex $x$ contains a tube over some open set $U\ni x$ with some bound $r$, and hence the tube over a member of $\mathcal B$ with a bound $n\ge r$. So this family is a base. $\blacksquare$
