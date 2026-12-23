---
name: Fréchet–Urysohn wedges of copies
kind: transfer
operator: wedge-of-copies
clauses:
  - [~arg1.t1, ~arg1.frechet-urysohn, ~arg1.countable-strong-fan-tightness, ~arg2.first-countable, result.frechet-urysohn]
  - [~arg1.t1, ~arg1.first-countable, ~arg2.frechet-urysohn, ~arg2.countable-strong-fan-tightness, result.frechet-urysohn]
conditions: [arg1.nonempty]
status: lean
lean: TopologyByExample.WedgeOfCopies.frechetUrysohnSpace_right
lean_proof: "⟨fun h0 h1 h2 h3 ↦ by have := h0; have := h1; have := h2; have := h3; exact TopologyByExample.WedgeOfCopies.frechetUrysohnSpace_right h2, fun h0 h1 h2 h3 ↦ by have := h0; have := h1; have := h2; have := h3; exact TopologyByExample.WedgeOfCopies.frechetUrysohnSpace_left h3⟩"
---
## Statement

Let $X$ be a nonempty [T₁ space](../properties/t1.md), let $L$ be a space, and let $X\bowtie L$ be the [wedge of copies](../operators/wedge-of-copies.md) of $X$ over $L$. The wedge is a [Fréchet–Urysohn space](../properties/frechet-urysohn.md) if one of the two spaces is [first countable](../properties/first-countable.md) and the other is a Fréchet–Urysohn space with [countable strong fan tightness](../properties/countable-strong-fan-tightness.md).

## Proof

The space $X$ is a Fréchet–Urysohn space in both cases. The product $X\times L$ is one, by the theorem on [products with first-countable spaces](product-frechet-urysohn-strong-fan-tightness-first-countable.md).

Let $A$ be a subset of the wedge and let $z\in\overline A$. If $z$ is the vertex, then $x_0\in\overline{\pi(A)}$. So there are points $a_n\in A$ with $\pi(a_n)\to x_0$. Since the sets $\pi^{-1}(V)$ with $V$ a neighbourhood of $x_0$ form a neighbourhood base at the vertex, $a_n\to z$. If $z$ is not the vertex, use that the complement of the vertex is an open subspace of the wedge and a subspace of $X\times L$. So $z$ is the limit of a sequence in $A$. $\blacksquare$
