---
name: Local connectedness of wedges of copies
kind: transfer
operator: wedge-of-copies
clauses:
  - [~arg1.t1, ~arg1.locally-connected, ~arg2.locally-connected, result.locally-connected]
  - [~arg1.t1, ~result.locally-connected, arg1.locally-connected]
  - [~arg1.t1, ~result.locally-connected, arg2.locally-connected]
  - [~arg1.t1, ~arg1.locally-path-connected, ~arg2.locally-path-connected, result.locally-path-connected]
  - [~arg1.t1, ~result.locally-path-connected, arg1.locally-path-connected]
  - [~arg1.t1, ~result.locally-path-connected, arg2.locally-path-connected]
conditions: [arg1.nontrivial, arg2.nonempty]
status: lean
lean: TopologyByExample.WedgeOfCopies.locallyPathConnectedSpace_iff
lean_proof: "⟨fun h0 h1 h2 ↦ by have := h0; have := h1; have := h2; exact (TopologyByExample.WedgeOfCopies.locallyConnectedSpace_iff (X := X) (L := Y)).2 ⟨h1, h2⟩, fun h0 h1 ↦ by have := h0; have := h1; exact ((TopologyByExample.WedgeOfCopies.locallyConnectedSpace_iff (X := X) (L := Y)).1 h1).1, fun h0 h1 ↦ by have := h0; have := h1; exact ((TopologyByExample.WedgeOfCopies.locallyConnectedSpace_iff (X := X) (L := Y)).1 h1).2, fun h0 h1 h2 ↦ by have := h0; have := h1; have := h2; exact (TopologyByExample.WedgeOfCopies.locallyPathConnectedSpace_iff (X := X) (L := Y)).2 ⟨h1, h2⟩, fun h0 h1 ↦ by have := h0; have := h1; exact ((TopologyByExample.WedgeOfCopies.locallyPathConnectedSpace_iff (X := X) (L := Y)).1 h1).1, fun h0 h1 ↦ by have := h0; have := h1; exact ((TopologyByExample.WedgeOfCopies.locallyPathConnectedSpace_iff (X := X) (L := Y)).1 h1).2⟩"
---
## Statement

Let $X$ be a [T₁ space](../properties/t1.md) with at least two points, let $L$ be a nonempty space, and let $X\bowtie L$ be the [wedge of copies](../operators/wedge-of-copies.md) of $X$ over $L$. The wedge is [locally connected](../properties/locally-connected.md) or [locally path connected](../properties/locally-path-connected.md) if and only if both $X$ and $L$ have the same property.

## Proof

*If $X$ and $L$ have the property.* A neighbourhood of the vertex contains $\pi^{-1}(V)$ for a neighbourhood $V$ of $x_0$, and $V$ contains a connected, or path connected, neighbourhood $C$ of $x_0$. The set $\pi^{-1}(C)$ is the union of the sets $\{[x,l]:x\in C\}$ with $l\in L$. These are images of $C$ and contain the vertex. So $\pi^{-1}(C)$ is connected, or path connected. The complement of the vertex is an open subspace of $X\times L$, and the product of two locally (path) connected spaces [is](product-locally-connected.md) [locally (path) connected](product-locally-path-connected.md).

*If the wedge has the property.* The projection $\pi:X\bowtie L\to X$ is an open continuous surjection. The complement of the vertex is open in the wedge, and it is the product $(X\setminus\{x_0\})\times L$. Its projection to $L$ is an open continuous surjection as well. Both properties pass to open subspaces and to images under such maps. $\blacksquare$
