---
name: Countable tightness and sequences in wedges of copies
kind: transfer
operator: wedge-of-copies
clauses:
  - [~arg1.t1, ~result.countable-tightness, arg1.countable-tightness]
  - [~arg1.t1, ~result.countable-tightness, arg2.countable-tightness]
  - [~arg1.t1, ~arg1.countable-tightness, ~arg2.first-countable, result.countable-tightness]
  - [~arg1.t1, ~arg1.first-countable, ~arg2.countable-tightness, result.countable-tightness]
  - [~arg1.t1, ~result.frechet-urysohn, arg1.frechet-urysohn]
  - [~arg1.t1, ~result.frechet-urysohn, arg2.frechet-urysohn]
  - [~arg1.t1, ~arg2.t1, ~result.sequential, arg1.sequential]
  - [~arg1.t1, ~arg2.t1, ~result.sequential, arg2.sequential]
conditions: [arg1.nontrivial, arg2.nonempty]
status: lean
lean: TopologyByExample.WedgeOfCopies.countablyTightSpace_factors
lean_proof: "⟨fun h0 h1 ↦ by have := h0; have := h1; exact (TopologyByExample.WedgeOfCopies.countablyTightSpace_factors (X := X) (L := Y)).1, fun h0 h1 ↦ by have := h0; have := h1; exact (TopologyByExample.WedgeOfCopies.countablyTightSpace_factors (X := X) (L := Y)).2, fun h0 h1 h2 ↦ by have := h0; have := h1; have := h2; exact TopologyByExample.WedgeOfCopies.countablyTightSpace_of_firstCountable_right, fun h0 h1 h2 ↦ by have := h0; have := h1; have := h2; exact TopologyByExample.WedgeOfCopies.countablyTightSpace_of_firstCountable_left, fun h0 h1 ↦ by have := h0; have := h1; exact (TopologyByExample.WedgeOfCopies.frechetUrysohnSpace_factors (X := X) (L := Y)).1, fun h0 h1 ↦ by have := h0; have := h1; exact (TopologyByExample.WedgeOfCopies.frechetUrysohnSpace_factors (X := X) (L := Y)).2, fun h0 h1 h2 ↦ by have := h0; have := h1; have := h2; exact (TopologyByExample.WedgeOfCopies.sequentialSpace_factors (X := X) (L := Y)).1, fun h0 h1 h2 ↦ by have := h0; have := h1; have := h2; exact (TopologyByExample.WedgeOfCopies.sequentialSpace_factors (X := X) (L := Y)).2⟩"
---
## Statement

Let $X$ be a [T₁ space](../properties/t1.md) with at least two points, let $L$ be a nonempty space, and let $X\bowtie L$ be the [wedge of copies](../operators/wedge-of-copies.md) of $X$ over $L$. If the wedge is [countably tight](../properties/countable-tightness.md) or [Fréchet–Urysohn](../properties/frechet-urysohn.md), then so are $X$ and $L$. If $L$ is T₁ and the wedge is [sequential](../properties/sequential.md), then so are $X$ and $L$. Conversely, the wedge is countably tight if one of the two spaces is countably tight and the other is [first countable](../properties/first-countable.md).

## Proof

The wedge contains subspaces homeomorphic to $X$ and to $L$. They are closed if $L$ is T₁. Countable tightness and the Fréchet–Urysohn property pass to subspaces, and sequentiality passes to [closed subspaces](closed-subspace-sequential.md).

For the converse, $X$ is countably tight in both cases, since first countable spaces are countably tight. Let $A\subseteq X\bowtie L$, and let $z\in\overline A$. If $z$ is the vertex, then $x_0\in\overline{\pi(A)}$. So there is a countable set $C\subseteq A$ with $x_0\in\overline{\pi(C)}$. Every neighbourhood of the vertex contains $\pi^{-1}(V)$ for a neighbourhood $V$ of $x_0$, and so it meets $C$. If $z$ is not the vertex, use that the complement of the vertex is an open subspace of the wedge and a subspace of $X\times L$. This product is countably tight, by the theorem on [products with first-countable spaces](product-countable-tightness-first-countable.md). $\blacksquare$
