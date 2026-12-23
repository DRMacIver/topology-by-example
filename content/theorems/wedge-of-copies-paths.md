---
name: Paths in wedges of copies
kind: transfer
operator: wedge-of-copies
clauses:
  - [~arg1.t1, ~arg1.totally-path-disconnected, ~arg2.totally-path-disconnected, result.totally-path-disconnected]
  - [~arg1.t1, ~result.totally-path-disconnected, arg1.totally-path-disconnected]
  - [~arg1.t1, ~result.totally-path-disconnected, arg2.totally-path-disconnected]
conditions: [arg1.nontrivial, arg2.nonempty]
status: lean
lean: TopologyByExample.WedgeOfCopies.totallyPathDisconnectedSpace_iff
lean_proof: "⟨fun h0 h1 h2 ↦ by have := h0; have := h1; have := h2; exact (TopologyByExample.WedgeOfCopies.totallyPathDisconnectedSpace_iff (X := X) (L := Y)).2 ⟨h1, h2⟩, fun h0 h1 ↦ by have := h0; have := h1; exact ((TopologyByExample.WedgeOfCopies.totallyPathDisconnectedSpace_iff (X := X) (L := Y)).1 h1).1, fun h0 h1 ↦ by have := h0; have := h1; exact ((TopologyByExample.WedgeOfCopies.totallyPathDisconnectedSpace_iff (X := X) (L := Y)).1 h1).2⟩"
---
## Statement

Let $X$ be a [T₁ space](../properties/t1.md) with at least two points, let $L$ be a nonempty space, and let $X\bowtie L$ be the [wedge of copies](../operators/wedge-of-copies.md) of $X$ over $L$. The wedge is [totally path disconnected](../properties/totally-path-disconnected.md) if and only if $X$ and $L$ are.

## Proof

The wedge contains subspaces homeomorphic to $X$ and to $L$, which gives one direction.

Let $X$ and $L$ be totally path disconnected, and let $\gamma$ be a path in the wedge. The composition of $\gamma$ with the projection to $X$ is a path in $X$. So it is constant with some value $x$. If $x=x_0$, then $\gamma$ is constant. Otherwise $\gamma$ is a path in the fibre over $x$, which is homeomorphic to $L$. So it is constant. $\blacksquare$
