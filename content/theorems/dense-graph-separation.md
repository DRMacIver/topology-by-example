---
name: Separation in graphs on dense sets
kind: transfer
operator: dense-graph
clauses:
  - [~arg1.t1, result.t1]
  - [~arg1.t1, ~arg1.regular, result.regular]
  - [~result.completely-normal, arg1.completely-normal]
  - [~result.perfectly-normal, arg1.perfectly-normal]
status: lean
lean: TopologyByExample.DenseGraph.isClosedEmbedding_v
lean_proof: "⟨fun _ ↦ inferInstance, fun _ _ ↦ inferInstance, fun _ ↦ (TopologyByExample.DenseGraph.isClosedEmbedding_v (S := TopologyByExample.DenseGraph.selected X)).isInducing.completelyNormalSpace, fun _ ↦ (TopologyByExample.DenseGraph.isClosedEmbedding_v (S := TopologyByExample.DenseGraph.selected X)).isInducing.perfectlyNormalSpace⟩"
---
## Statement

The [graph on a dense set](../operators/dense-graph.md) preserves $T_1$ and takes regular $T_1$ spaces to regular spaces.
Complete normality and perfect normality pass from the graph to the original space,
which embeds as the closed set of vertices.

## Proof

The edges are open and the vertices carry the topology of $X$, so $X$ is embedded as a closed set. Complete and perfect normality pass to closed subspaces. Now let $X$ be $T_1$.

*Bounded closed subsets of an edge are closed.* Let $K$ be a closed subset of an edge $e$ from $a$ to $b$, and suppose that the coordinates of its points have absolute value at most $n$. A vertex has an open neighbourhood $U$ in $X$ that does not contain both $a$ and $b$. The tube over $U$ with bound $n+1$ misses $K$. The other edges are open and miss $K$ too, so $K$ is closed in $G(X)$.

In particular the points of the edges are closed. The vertices are closed points of the closed set $X$. So $G(X)$ is $T_1$.

*Regularity.* Let $X$ also be regular. A neighbourhood of a point of an edge contains a compact interval of this edge around the point, and this interval is closed in $G(X)$. A neighbourhood of a vertex $x$ contains the tube over an open set $U\ni x$ with some bound $r>0$. Choose an open set $V\ni x$ with $\overline V\subseteq U$. The closure of the tube over $V$ with bound $r+1$ contains only vertices in $\overline V$ and points of edges in the tube over $\overline V$ with bound $r$. So it is contained in the tube over $U$ with bound $r$. $\blacksquare$
