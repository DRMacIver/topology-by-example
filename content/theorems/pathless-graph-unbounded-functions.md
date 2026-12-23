---
name: Graphs with pathless edges are not pseudocompact
kind: transfer
operator: pathless-graph
conditions: [arg1.nontrivial]
clauses:
  - [~arg1.t1, ~result.pseudocompact]
status: lean
lean: TopologyByExample.PathlessGraph.not_pseudocompactSpace
lean_proof: "fun h ↦ by let := h; exact TopologyByExample.PathlessGraph.not_pseudocompactSpace"
---
## Statement

If $X$ is a $T_1$ space with more than one point, then the [graph with pathless edges](../operators/pathless-graph.md) $P_G(X)$ is not [pseudocompact](../properties/pseudocompact.md).

## Proof

Let $h$ be the [height on the edges](pathless-graph-height.md). It is continuous on each edge and takes all real values, and the tubes $T(U,r)$ that it defines form neighbourhood bases at the vertices. They are described by $h$ in the same way as in the [graph on a dense set](../operators/dense-graph.md).

The proof is that of the same result for [graphs on dense sets](dense-graph-unbounded-functions.md). It uses only this description of the tubes and the following facts: the edges are open metrizable subspaces, the vertices form [a closed copy of $X$](pathless-graph-separation.md), distinct edges are disjoint, and between any two different ends of edges there are infinitely many edges. If $X$ is separable, there are only countably many edges. $\blacksquare$
