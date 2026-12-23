---
name: Countable dispersion sets of wedges of copies
kind: transfer
operator: wedge-of-copies
clauses:
  - [~arg1.t1, ~result.has-countable-dispersion-set, arg1.has-countable-dispersion-set]
  - [~arg1.t1, ~result.has-countable-dispersion-set, arg2.has-countable-dispersion-set]
  - [~arg1.t1, ~result.has-countable-dispersion-set, arg1.countable, arg2.totally-disconnected]
  - [~arg1.connected, ~result.has-countable-dispersion-set, arg2.countable, arg1.has-dispersion-point]
  - [~arg1.t1, ~arg1.countable, ~arg1.has-dispersion-point, ~arg2.has-countable-dispersion-set, result.has-countable-dispersion-set]
  - [~arg1.t1, ~arg1.has-countable-dispersion-set, ~arg2.countable, ~arg2.totally-disconnected, result.has-countable-dispersion-set]
conditions: [arg1.nontrivial, arg2.nonempty]
status: lean
lean: TopologyByExample.WedgeOfCopies.hasCountableDispersionSet_factors
lean_proof: "⟨fun h0 h1 ↦ by have := h0; have := h1; exact (TopologyByExample.WedgeOfCopies.hasCountableDispersionSet_factors (X := X) (L := Y)).1, fun h0 h1 ↦ by have := h0; have := h1; exact (TopologyByExample.WedgeOfCopies.hasCountableDispersionSet_factors (X := X) (L := Y)).2, fun h0 h1 ↦ or_iff_not_imp_left.2 fun h2 ↦ by have := h0; have := h1; have := not_countable_iff.1 h2; exact TopologyByExample.WedgeOfCopies.totallyDisconnectedSpace_of_uncountable (X := X) (L := Y), fun h0 h1 ↦ or_iff_not_imp_left.2 fun h2 ↦ by have := h0; have := h1; have := not_countable_iff.1 h2; exact TopologyByExample.WedgeOfCopies.hasDispersionPoint_of_uncountable (X := X) (L := Y), fun h0 h1 h2 h3 ↦ by have := h0; have := h1; have := h2; have := h3; exact TopologyByExample.WedgeOfCopies.hasCountableDispersionSet_of_countable_left, fun h0 h1 h2 h3 ↦ by have := h0; have := h1; have := h2; have := h3; exact TopologyByExample.WedgeOfCopies.hasCountableDispersionSet_of_countable_right⟩"
---
## Statement

Let $X$ be a [T₁ space](../properties/t1.md) with at least two points, let $L$ be a nonempty space, and let $X\bowtie L$ be the [wedge of copies](../operators/wedge-of-copies.md) of $X$ over $L$. If the wedge has a [countable dispersion set](../properties/has-countable-dispersion-set.md), then the following hold.

- Both $X$ and $L$ have a countable dispersion set.
- If $X$ is not [countable](../properties/countable.md), then $L$ is [totally disconnected](../properties/totally-disconnected.md).
- If $L$ is not countable and $X$ is [connected](../properties/connected.md), then $X$ has a [dispersion point](../properties/has-dispersion-point.md). Here $X$ need not be T₁.

Conversely, the wedge has a countable dispersion set in each of the following cases.

- The space $X$ is countable and has a dispersion point, and $L$ has a countable dispersion set.
- The space $X$ has a countable dispersion set, and $L$ is countable and totally disconnected.

## Proof

Let $D$ be a countable set such that every connected subset of its complement in the wedge has at most one point. The set $D$ meets each subspace in a countable dispersion set of the subspace, and the wedge contains subspaces homeomorphic to $X$ and to $L$. If $X$ is uncountable, there is an $x\ne x_0$ such that the fibre over $x$ is disjoint from $D$. This fibre is homeomorphic to $L$, so $L$ is totally disconnected. If $L$ is uncountable, there is an $l\in L$ such that $D$ contains no point $[x,l]$ with $x\ne x_0$. If $C\subseteq X\setminus\{x_0\}$ is connected, then $\{[x,l]:x\in C\}$ is a connected set disjoint from $D$, so $C$ has at most one point. Hence $X\setminus\{x_0\}$ is totally disconnected, and $x_0$ is a dispersion point if $X$ is connected. This argument does not use that $X$ is T₁.

For the converse, let first $X$ be countable with a dispersion point, and let $E$ be a countable dispersion set of $L$. By the choice of the base point $X\setminus\{x_0\}$ is totally disconnected. The vertex and the points $[x,l]$ with $x\in X$ and $l\in E$ form a countable set. A connected set disjoint from it lies in the product $(X\setminus\{x_0\})\times(L\setminus E)$ of two totally disconnected spaces, so it has at most one point.

Now let $E$ be a countable dispersion set of $X$, and let $L$ be countable and totally disconnected. The set $\pi^{-1}(E)$ is countable. Let $C$ be a connected set disjoint from it. Then $\pi(C)$ is a connected subset of $X\setminus E$, so it is empty or has one point $x$. In the second case $C$ is contained in the fibre over $x$. This fibre is a point or is homeomorphic to $L$, so $C$ has one point. $\blacksquare$
