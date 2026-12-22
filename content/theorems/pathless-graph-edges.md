---
name: Meagreness, paths and compact neighbourhoods in graphs with pathless edges
kind: transfer
operator: pathless-graph
conditions: [arg1.nontrivial]
clauses:
  - [~arg1.t1, ~result.weakly-locally-compact]
  - [~arg1.t1, ~result.second-category]
  - [~arg1.t1, ~result.sequentially-discrete]
  - [~arg1.t1, ~result.path-connected]
  - [~arg1.t1, ~result.locally-path-connected]
status: lean
lean: TopologyByExample.EdgeGraph.isMeagre
lean_proof: "⟨fun _ ↦ TopologyByExample.PathlessGraph.not_weaklyLocallyCompact, fun _ h ↦ h ((TopologyByExample.PathlessGraph.edgeGraph (S := TopologyByExample.DenseGraph.selected X)).isMeagre TopologyByExample.DenseGraph.dense_selected TopologyByExample.PathlessGraph.edge_meagre), fun _ ↦ (TopologyByExample.PathlessGraph.edgeGraph (S := TopologyByExample.DenseGraph.selected X)).not_sequentiallyDiscreteSpace, fun _ ↦ (TopologyByExample.PathlessGraph.edgeGraph (S := TopologyByExample.DenseGraph.selected X)).not_pathConnectedSpace.1, fun _ ↦ (TopologyByExample.PathlessGraph.edgeGraph (S := TopologyByExample.DenseGraph.selected X)).not_pathConnectedSpace.2⟩"
---
## Statement

For a nontrivial $T_1$ space $X$ the [graph with pathless edges](../operators/pathless-graph.md)
is meagre. It is not weakly locally compact and not sequentially discrete, and it is neither path connected nor locally path connected.

## Proof

At a selected vertex, fix a second selected vertex. Every neighbourhood
contains points at a common interior position on all the parallel edges
to that vertex. These points form an infinite closed discrete set. Indeed,
at each vertex there is a tube missing at least one of the two vertices
and omitting that position on boundary edges. This rules out a compact
neighbourhood.

Every nonempty tube meets some edge interior since the selected vertices
are dense and the [model edge](../spaces/sine-continuum-network/index.md)
has no isolated points. The vertices are therefore nowhere dense. The interior of the model edge
is open in the meagre model edge, so it is a union of nowhere dense sets $K_n$. Let $L_n$ be the union of the copies of $K_n$
in all the edges. The edge interiors are open, so the closure of $L_n$ meets each of them in the closure of the copy of $K_n$ in it.
Hence an open set contained in the closure of $L_n$ consists of vertices, and it is empty. The graph is the union of the set of vertices
and the nowhere dense sets $L_n$.

An edge interior is metrizable and has no isolated points, so it contains a sequence that converges to a point while avoiding it.

Let $\gamma$ be a path that contains a point $z$ of an edge interior. The set $\gamma^{-1}(z)$ is closed. It is also open, since the edge interior is open
and every path in it is constant. So $\gamma$ is constant. Hence the path component of $z$ is $\{z\}$, and the graph is not path connected. The point $z$ is not isolated, so the graph is not locally path connected. $\blacksquare$
