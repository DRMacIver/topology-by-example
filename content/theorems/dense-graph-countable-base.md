---
name: Countable bases and Lindelöf graphs on dense sets
kind: transfer
operator: dense-graph
clauses:
  - [~arg1.second-countable, result.second-countable]
  - [~arg1.separable, ~arg1.lindelof, result.lindelof]
  - [~result.lindelof, arg1.lindelof]
status: lean
lean: TopologyByExample.EdgeGraph.secondCountableTopology
lean_proof: "⟨(fun h ↦ by let := h; exact (TopologyByExample.DenseGraph.edgeGraph (S := TopologyByExample.DenseGraph.selected X)).secondCountableTopology), (fun h1 h ↦ by let := h1; let := h; exact (TopologyByExample.DenseGraph.edgeGraph (S := TopologyByExample.DenseGraph.selected X)).lindelofSpace), (fun h ↦ by let := h; exact (TopologyByExample.DenseGraph.edgeGraph (S := TopologyByExample.DenseGraph.selected X)).isClosedEmbedding_v.LindelofSpace)⟩"
---
## Statement

If $X$ is [second countable](../properties/second-countable.md), then so is the [graph on a dense set](../operators/dense-graph.md) $G(X)$. If $X$ is separable and [Lindelöf](../properties/lindelof.md), then $G(X)$ is Lindelöf. If $G(X)$ is Lindelöf, then so is $X$.

## Proof

*A countable base.* Let $X$ be second countable. Then $X$ is separable, so the graph has only countably many edges. Let $\mathcal B$ be a countable base of $X$. The tubes over the members of $\mathcal B$ with bounds $1,2,3,\dots$, together with countable bases of the edges, form a countable family of open sets. The edges are open, and each neighbourhood of a vertex $x$ contains a tube over some open set $U\ni x$ with some bound $r$, and hence the tube over a member of $\mathcal B$ with a bound $n\ge r$. So this family is a base.

*Lindelöf spaces.* If $X$ is separable and Lindelöf, then $G(X)$ is the union of the subspace $X$ and countably many real lines, which are all Lindelöf. So $G(X)$ is Lindelöf. Conversely, $X$ is [a closed subspace of $G(X)$](dense-graph-separation.md), and closed subspaces of Lindelöf spaces are Lindelöf. $\blacksquare$
