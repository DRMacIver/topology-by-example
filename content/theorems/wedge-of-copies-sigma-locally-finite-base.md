---
name: σ-locally finite bases of wedges of copies
kind: transfer
operator: wedge-of-copies
clauses:
  - [~arg1.t2, ~arg1.sigma-locally-finite-base, ~arg2.sigma-locally-finite-base, result.sigma-locally-finite-base]
  - [~arg1.t2, ~result.sigma-locally-finite-base, arg1.sigma-locally-finite-base]
  - [~arg1.t2, ~result.sigma-locally-finite-base, arg2.sigma-locally-finite-base]
conditions: [arg1.nontrivial, arg2.nonempty]
status: lean
lean: TopologyByExample.WedgeOfCopies.sigmaLocallyFiniteBase_iff
lean_proof: "⟨fun h0 h1 h2 ↦ by have := h0; have := h1; have := h2; exact (TopologyByExample.WedgeOfCopies.sigmaLocallyFiniteBase_iff (X := X) (L := Y)).2 ⟨h1, h2⟩, fun h0 h1 ↦ by have := h0; have := h1; exact ((TopologyByExample.WedgeOfCopies.sigmaLocallyFiniteBase_iff (X := X) (L := Y)).1 h1).1, fun h0 h1 ↦ by have := h0; have := h1; exact ((TopologyByExample.WedgeOfCopies.sigmaLocallyFiniteBase_iff (X := X) (L := Y)).1 h1).2⟩"
---
## Statement

Let $X$ be a [Hausdorff space](../properties/t2.md) with at least two points, let $L$ be a nonempty space, and let $X\bowtie L$ be the [wedge of copies](../operators/wedge-of-copies.md) of $X$ over $L$. The wedge has a [σ-locally finite base](../properties/sigma-locally-finite-base.md) if and only if $X$ and $L$ have one.

## Proof

The property passes to subspaces: the traces of the members of a σ-locally finite base form one of the subspace. The wedge contains subspaces homeomorphic to $X$ and to $L$.

Conversely, let $X$ and $L$ have σ-locally finite bases. The complement $Y$ of the vertex is an open subspace of the wedge and a subspace of $X\times L$. The [product](product-sigma-locally-finite-base.md) has a σ-locally finite base, and hence so has $Y$. Let $\bigcup_n\mathcal B_n$ be a base of $Y$ with each $\mathcal B_n$ locally finite in $Y$. A space with a σ-locally finite base is first countable. So $x_0$ has a decreasing neighbourhood base $V_0,V_1,\dots$ of open sets. Since $X$ is Hausdorff, no other point is in $\overline{V_m}$ for all $m$. For $n,m\in\mathbb N$ let $\mathcal B_{n,m}$ consist of the sets $B\cap\pi^{-1}(X\setminus\overline{V_m})$ with $B\in\mathcal B_n$. This family is locally finite at each point of $Y$, and the neighbourhood $\pi^{-1}(V_m)$ of the vertex meets none of its members. So it is locally finite in the wedge. The families $\mathcal B_{n,m}$ and the sets $\pi^{-1}(V_n)$ form a σ-locally finite base. $\blacksquare$
