---
name: Countable bases of wedges of copies
kind: transfer
operator: wedge-of-copies
clauses:
  - [~arg1.t1, ~arg1.first-countable, ~arg2.first-countable, result.first-countable]
  - [~arg1.t1, ~result.first-countable, arg1.first-countable]
  - [~arg1.t1, ~result.first-countable, arg2.first-countable]
  - [~arg1.t1, ~arg1.second-countable, ~arg2.second-countable, result.second-countable]
  - [~arg1.t1, ~result.second-countable, arg1.second-countable]
  - [~arg1.t1, ~result.second-countable, arg2.second-countable]
conditions: [arg1.nontrivial, arg2.nonempty]
status: lean
lean: TopologyByExample.WedgeOfCopies.secondCountableTopology_iff
lean_proof: "⟨fun h0 h1 h2 ↦ by have := h0; have := h1; have := h2; exact (TopologyByExample.WedgeOfCopies.firstCountableTopology_iff (X := X) (L := Y)).2 ⟨h1, h2⟩, fun h0 h1 ↦ by have := h0; have := h1; exact ((TopologyByExample.WedgeOfCopies.firstCountableTopology_iff (X := X) (L := Y)).1 h1).1, fun h0 h1 ↦ by have := h0; have := h1; exact ((TopologyByExample.WedgeOfCopies.firstCountableTopology_iff (X := X) (L := Y)).1 h1).2, fun h0 h1 h2 ↦ by have := h0; have := h1; have := h2; exact (TopologyByExample.WedgeOfCopies.secondCountableTopology_iff (X := X) (L := Y)).2 ⟨h1, h2⟩, fun h0 h1 ↦ by have := h0; have := h1; exact ((TopologyByExample.WedgeOfCopies.secondCountableTopology_iff (X := X) (L := Y)).1 h1).1, fun h0 h1 ↦ by have := h0; have := h1; exact ((TopologyByExample.WedgeOfCopies.secondCountableTopology_iff (X := X) (L := Y)).1 h1).2⟩"
---
## Statement

Let $X$ be a [T₁ space](../properties/t1.md) with at least two points, let $L$ be a nonempty space, and let $X\bowtie L$ be the [wedge of copies](../operators/wedge-of-copies.md) of $X$ over $L$. The wedge is [first countable](../properties/first-countable.md) or [second countable](../properties/second-countable.md) if and only if both $X$ and $L$ have the same property.

## Proof

The wedge contains subspaces homeomorphic to $X$ and to $L$, and both properties pass to subspaces.

Conversely, the complement of the vertex is a subspace of $X\times L$. So it is first countable, or second countable, if $X$ and $L$ are. If $V_0,V_1,\dots$ is a neighbourhood base at $x_0$, then the sets $\pi^{-1}(V_n)$ form a neighbourhood base at the vertex. If $\mathcal B$ is a countable base of $X$, then the sets $\pi^{-1}(B)$ with $B\in\mathcal B$ form, with a countable base of the complement of the vertex, a countable base of the wedge. $\blacksquare$
