---
name: Obstructions from Bernstein edges
kind: transfer
operator: bernstein-graph
clauses:
  - [~arg1.t1, ~arg1.separable, ~result.sigma-compact, arg1.countable]
  - [~arg1.t1, ~arg1.separable, ~result.has-countable-dispersion-set, arg1.countable]
  - [~arg1.t1, ~arg1.separable, ~result.sequentially-discrete, arg1.countable]
  - [~arg1.t1, ~arg1.separable, ~result.second-category, arg1.countable]
status: lean
lean: TopologyByExample.DenseBernsteinGraph.edge_obstructions
lean_proof: "⟨fun _ _ h ↦ by_contra fun hn ↦ (TopologyByExample.DenseBernsteinGraph.edge_obstructions hn).1 h, fun _ _ h ↦ by_contra fun hn ↦ (TopologyByExample.DenseBernsteinGraph.edge_obstructions hn).2.1 h, fun _ _ h ↦ by_contra fun hn ↦ (TopologyByExample.DenseBernsteinGraph.edge_obstructions hn).2.2.1 h, fun _ _ h ↦ by_contra fun hn ↦ (TopologyByExample.DenseBernsteinGraph.edge_obstructions hn).2.2.2 h⟩"
---
## Statement

For an uncountable separable T₁ space $X$, the [graph with Bernstein edges](../operators/bernstein-graph.md) is meagre,
is not σ-compact, has no countable dispersion set and is not
sequentially discrete.

## Proof

There are at least two chosen vertices. The vertex set is closed
and has empty interior, since every tube over a nonempty open set
contains a tail of some edge. Each open edge is meagre, hence
meagre in the graph. There are only countably many of them.

On any edge the bands $|t|\le n$ are [closed in the graph](bernstein-graph-separation.md).
If the graph were σ-compact so would be every band, and hence the
entire edge. This contradicts the failure of σ-compactness of $B$.
A countable dispersion set would restrict to one on the edge, but
[$B$ admits none](../spaces/bernstein-connected-set/has-countable-dispersion-set.md).
Finally a nontrivial connected metric space such as $B$ contains
a sequence converging to a point while avoiding it. $\blacksquare$
