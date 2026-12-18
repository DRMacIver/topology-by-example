---
name: Cardinality of the graph with Bernstein edges
kind: transfer
operator: bernstein-graph
conditions: [arg1.nontrivial]
clauses:
  - [~arg1.t1, ~arg1.separable, ~arg1.cardinality-at-most-c, result.cardinality-c]
  - [~arg1.t1, ~arg1.separable, ~arg1.cardinality-2-to-c, result.cardinality-2-to-c]
  - [~result.cardinality-at-most-c, arg1.cardinality-at-most-c]
status: lean
lean: TopologyByExample.DenseBernsteinGraph.cardinality
lean_proof: "⟨fun _ _ h ↦ (TopologyByExample.DenseBernsteinGraph.cardinality.trans (max_eq_right h)), fun _ _ h ↦ by rw [TopologyByExample.DenseBernsteinGraph.cardinality, h, max_eq_left (Cardinal.cantor _).le], fun h ↦ (Cardinal.mk_le_of_injective (TopologyByExample.DenseBernsteinGraph.isClosedEmbedding_v (S := TopologyByExample.DenseGraph.selected X)).injective).trans h⟩"
---
## Statement

For nontrivial separable $T_1$ spaces $X$, the [graph with Bernstein edges](../operators/bernstein-graph.md) in $X$ has cardinality
$\max\{|X|,\mathfrak c\}$. For every nontrivial $X$ the graph has at least
as many points as $X$.

## Proof

The vertex set embeds in the graph. For a separable T₁ space with
at least two points the graph adds countably many copies of $B$,
each of cardinality $\mathfrak c$, and at least one such copy occurs. $\blacksquare$
