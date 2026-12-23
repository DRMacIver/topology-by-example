---
name: Separation in graphs with pathless edges
kind: transfer
operator: pathless-graph
clauses:
  - [~arg1.t1, result.t1]
  - [~arg1.t1, ~arg1.regular, result.regular]
  - [~result.completely-normal, arg1.completely-normal]
  - [~result.perfectly-normal, arg1.perfectly-normal]
status: lean
lean: TopologyByExample.PathlessGraph.isClosedEmbedding_v
lean_proof: "⟨fun _ ↦ inferInstance, fun _ _ ↦ inferInstance, fun _ ↦ (TopologyByExample.PathlessGraph.isClosedEmbedding_v (S := TopologyByExample.DenseGraph.selected X)).isInducing.completelyNormalSpace, fun _ ↦ (TopologyByExample.PathlessGraph.isClosedEmbedding_v (S := TopologyByExample.DenseGraph.selected X)).isInducing.perfectlyNormalSpace⟩"
---
## Statement

The [graph with pathless edges](../operators/pathless-graph.md)
preserves the $T_1$ property and regularity of regular $T_1$ spaces.
Complete normality and perfect normality pass from the graph to $X$.

## Proof

The vertices form a closed copy of $X$, because the edges without their endpoints are open and the vertices carry the topology of $X$. A closed subset of one model
edge missing both endpoints is closed in the graph. At a vertex, take a
tube whose vertex set omits at least one endpoint, with both pieces
missing the closed set. This gives closed singletons and arbitrarily
small closed neighbourhoods in the edge interiors.

For closed $U,P,Q$ with $q∉P$ and $p∉Q$, the corresponding tube is
closed. At a vertex outside $U$, use the tube formed from $X∖U$,
$E∖Q$ and $E∖P$. Thus regularity of $X$ and of the model edge yields
arbitrarily small closed neighbourhoods at vertices. Both remaining
properties are hereditary. $\blacksquare$
