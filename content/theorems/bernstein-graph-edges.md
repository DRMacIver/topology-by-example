---
name: Obstructions from Bernstein edges
kind: transfer
operator: bernstein-graph
conditions: [arg1.nontrivial]
clauses:
  - [~arg1.t1, ~result.sigma-compact]
  - [~arg1.t1, ~result.has-countable-dispersion-set]
  - [~arg1.t1, ~result.sequentially-discrete]
  - [~arg1.t1, ~result.second-category]
  - [~arg1.t1, ~result.path-connected]
  - [~arg1.t1, ~result.locally-path-connected]
status: lean
lean: TopologyByExample.DenseBernsteinGraph.no_dispersion
lean_proof: "⟨fun _ ↦ TopologyByExample.DenseBernsteinGraph.not_sigmaCompact, fun _ ↦ TopologyByExample.DenseBernsteinGraph.no_dispersion, fun _ ↦ TopologyByExample.DenseBernsteinGraph.not_sequentiallyDiscrete, fun _ h ↦ h ((TopologyByExample.DenseBernsteinGraph.edgeGraph (S := TopologyByExample.DenseGraph.selected X)).isMeagre TopologyByExample.DenseGraph.dense_selected TopologyByExample.BernsteinPlane.isMeagre_univ), fun _ ↦ by have := TopologyByExample.BernsteinPlane.totally_path_disconnected; exact (TopologyByExample.DenseBernsteinGraph.edgeGraph (S := TopologyByExample.DenseGraph.selected X)).not_pathConnectedSpace.1, fun _ ↦ by have := TopologyByExample.BernsteinPlane.totally_path_disconnected; exact (TopologyByExample.DenseBernsteinGraph.edgeGraph (S := TopologyByExample.DenseGraph.selected X)).not_pathConnectedSpace.2⟩"
---
## Statement

For a nontrivial T₁ space $X$, the [graph with Bernstein edges](../operators/bernstein-graph.md) is [meagre](../properties/second-category.md),
is not [σ-compact](../properties/sigma-compact.md), has no [countable dispersion set](../properties/has-countable-dispersion-set.md) and is not
[sequentially discrete](../properties/sequentially-discrete.md). It is neither path connected nor [locally path connected](../properties/locally-path-connected.md).

## Proof

There are at least two chosen vertices. The vertex set is closed
and has empty interior. Indeed, the chosen vertices are dense, so every nonempty open set $U$ contains one, and every tube over $U$
contains a tail of an edge at this vertex. The tails are not empty, as [$B$ meets every vertical line](../spaces/bernstein-connected-set/results/meets-continua.md).

The set $B$ is [meagre](../spaces/bernstein-connected-set/second-category.md), so $B=\bigcup_nK_n$ with
nowhere dense sets $K_n$. Let $L_n$ be the union of the copies of $K_n$ in all the edges.
The edges are open, so the closure of $L_n$ meets each edge in the closure of the copy
of $K_n$ in this edge. Hence an open set contained in the closure of $L_n$ meets no edge. So it is contained in the
vertex set, and it is empty. The graph is the union of the vertex set
and the nowhere dense sets $L_n$.

On any edge the bands $|t|\le n$ are [closed in the graph](bernstein-graph-separation.md).
If the graph were σ-compact so would be every band, and hence the
entire edge. This contradicts the fact that [$B$ is not σ-compact](../spaces/bernstein-connected-set/sigma-compact.md).
A countable dispersion set would restrict to one on the edge, but
[$B$ admits none](../spaces/bernstein-connected-set/has-countable-dispersion-set.md).
A nontrivial connected metric space such as $B$ contains
a sequence converging to a point while avoiding it.

Let $\gamma$ be a path that contains a point $z$ of an edge. The set $\gamma^{-1}(z)$ is closed.
It is also open, since the edge is open and [every path in $B$ is constant](../spaces/bernstein-connected-set/totally-path-disconnected.md).
So $\gamma$ is constant. Hence the path component of $z$ is $\{z\}$, and the graph is not path connected. The point $z$ is not isolated,
since the edge is a copy of $B$. So the graph is not locally path connected. $\blacksquare$
