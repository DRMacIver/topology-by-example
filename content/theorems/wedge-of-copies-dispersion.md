---
name: Dispersion points of wedges of copies
kind: transfer
operator: wedge-of-copies
clauses:
  - [~arg1.t1, ~arg1.has-dispersion-point, ~arg2.totally-disconnected, result.has-dispersion-point]
  - [~arg1.t1, ~result.has-dispersion-point, arg1.has-dispersion-point]
  - [~result.biconnected, arg1.biconnected]
  - [~arg1.t1, ~result.biconnected, arg2.totally-disconnected]
conditions: [arg1.nontrivial, arg2.nonempty]
status: lean
lean: TopologyByExample.WedgeOfCopies.hasDispersionPoint_iff
lean_proof: "⟨fun h0 h1 h2 ↦ by have := h0; have := h1; have := h2; exact (TopologyByExample.WedgeOfCopies.hasDispersionPoint_iff (X := X) (L := Y)).2 ⟨h1, h2⟩, fun h0 h1 ↦ by have := h0; have := h1; exact ((TopologyByExample.WedgeOfCopies.hasDispersionPoint_iff (X := X) (L := Y)).1 h1).1, fun h0 ↦ by have := h0; exact TopologyByExample.WedgeOfCopies.biconnectedSpace_left (X := X) (L := Y), fun h0 h1 ↦ by have := h0; have := h1; exact TopologyByExample.WedgeOfCopies.totallyDisconnectedSpace_right (X := X) (L := Y)⟩"
---
## Statement

Let $X$ be a [T₁ space](../properties/t1.md) with at least two points, let $L$ be a nonempty space, and let $X\bowtie L$ be the [wedge of copies](../operators/wedge-of-copies.md) of $X$ over $L$. The wedge has a [dispersion point](../properties/has-dispersion-point.md) if and only if $X$ has one and $L$ is [totally disconnected](../properties/totally-disconnected.md). If the wedge is [biconnected](../properties/biconnected.md), then $X$ is biconnected and $L$ is totally disconnected. For the claim that $X$ is biconnected the space $X$ need not be T₁.

## Proof

The wedge is [connected](wedge-of-copies-connected.md) if and only if $X$ is.

Let $X$ have a dispersion point and let $L$ be totally disconnected. Then $x_0$ is a dispersion point of $X$, by the choice of the base point. The complement of the vertex is the product of the totally disconnected spaces $X\setminus\{x_0\}$ and $L$. So it is totally disconnected.

Let $z$ be a dispersion point of the wedge, and let $l\in L$. A connected subset $C$ of $X\setminus\{\pi(z)\}$ gives a connected set $\{[x,l]:x\in C\}$ that does not contain $z$. So $C$ has at most one point, and $\pi(z)$ is a dispersion point of $X$. A space with a dispersion point [is biconnected](dispersion-point-implies-biconnected.md), so $L$ is totally disconnected by the last claim.

Let the wedge be biconnected. Then [of two disjoint connected subsets at least one has at most one point](disjoint-connected-subsets-of-biconnected.md). Let $X$ be the union of two disjoint connected sets $S$ and $T$, and let $l\in L$. The sets $\{[x,l]:x\in S\}$ and $\{[x,l]:x\in T\}$ are disjoint and connected, so $S$ or $T$ has at most one point. Since $X$ is connected, it is biconnected. This argument does not use that $X$ is T₁. Now let $X$ be T₁. Since $X$ is also connected and has at least two points, it is infinite. So there are two different points $x,y\in X\setminus\{x_0\}$. If $C\subseteq L$ is connected, then the sets $\{[x,l]:l\in C\}$ and $\{[y,l]:l\in C\}$ are disjoint and connected. Hence $C$ has at most one point. $\blacksquare$
