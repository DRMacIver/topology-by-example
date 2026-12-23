---
name: Convergent sequences and compact sets in wedges of copies
kind: transfer
operator: wedge-of-copies
clauses:
  - [~arg1.t1, ~arg1.sequentially-discrete, ~arg2.sequentially-discrete, result.sequentially-discrete]
  - [~arg1.t1, ~result.sequentially-discrete, arg1.sequentially-discrete]
  - [~arg1.t1, ~result.sequentially-discrete, arg2.sequentially-discrete]
  - [~arg1.t1, ~arg1.anticompact, ~arg2.anticompact, result.anticompact]
  - [~arg1.t1, ~result.anticompact, arg1.anticompact]
  - [~arg1.t1, ~result.anticompact, arg2.anticompact]
conditions: [arg1.nontrivial, arg2.nonempty]
status: lean
lean: TopologyByExample.WedgeOfCopies.anticompactSpace_iff
lean_proof: "⟨fun h0 h1 h2 ↦ by have := h0; have := h1; have := h2; exact (TopologyByExample.WedgeOfCopies.sequentiallyDiscreteSpace_iff (X := X) (L := Y)).2 ⟨h1, h2⟩, fun h0 h1 ↦ by have := h0; have := h1; exact ((TopologyByExample.WedgeOfCopies.sequentiallyDiscreteSpace_iff (X := X) (L := Y)).1 h1).1, fun h0 h1 ↦ by have := h0; have := h1; exact ((TopologyByExample.WedgeOfCopies.sequentiallyDiscreteSpace_iff (X := X) (L := Y)).1 h1).2, fun h0 h1 h2 ↦ by have := h0; have := h1; have := h2; exact (TopologyByExample.WedgeOfCopies.anticompactSpace_iff (X := X) (L := Y)).2 ⟨h1, h2⟩, fun h0 h1 ↦ by have := h0; have := h1; exact ((TopologyByExample.WedgeOfCopies.anticompactSpace_iff (X := X) (L := Y)).1 h1).1, fun h0 h1 ↦ by have := h0; have := h1; exact ((TopologyByExample.WedgeOfCopies.anticompactSpace_iff (X := X) (L := Y)).1 h1).2⟩"
---
## Statement

Let $X$ be a [T₁ space](../properties/t1.md) with at least two points, let $L$ be a nonempty space, and let $X\bowtie L$ be the [wedge of copies](../operators/wedge-of-copies.md) of $X$ over $L$. The wedge is [sequentially discrete](../properties/sequentially-discrete.md) or [anticompact](../properties/anticompact.md) if and only if both $X$ and $L$ have the same property.

## Proof

The wedge contains subspaces homeomorphic to $X$ and to $L$, and both properties pass to subspaces.

Let $X$ and $L$ be sequentially discrete, and let $z_n\to z$ in the wedge. Then $\pi(z_n)=\pi(z)$ for all large $n$. If $z$ is the vertex, this gives $z_n=z$. Otherwise these $z_n$ lie in the fibre over $\pi(z)$, which is homeomorphic to $L$. So $z_n=z$ for all large $n$.

Let $X$ and $L$ be anticompact, and let $K$ be a compact subset of the wedge. Then $\pi(K)$ is compact, hence finite. For $x\in\pi(K)$ with $x\ne x_0$ the fibre over $x$ is a closed copy of $L$. So its intersection with $K$ is compact and finite. The fibre over $x_0$ has one point. Hence $K$ is finite. $\blacksquare$
