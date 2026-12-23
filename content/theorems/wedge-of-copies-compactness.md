---
name: Compactness of wedges of copies
kind: transfer
operator: wedge-of-copies
clauses:
  - [~arg1.t1, ~arg2.t1, ~arg1.compact, ~arg2.compact, result.compact]
  - [~arg1.t1, ~arg2.t1, ~result.compact, arg1.compact]
  - [~arg1.t1, ~arg2.t1, ~result.compact, arg2.compact]
  - [~arg1.t1, ~arg2.t1, ~arg1.sequentially-compact, ~arg2.sequentially-compact, result.sequentially-compact]
  - [~arg1.t1, ~arg2.t1, ~result.sequentially-compact, arg1.sequentially-compact]
  - [~arg1.t1, ~arg2.t1, ~result.sequentially-compact, arg2.sequentially-compact]
  - [~arg1.t1, ~arg2.t1, ~arg1.sigma-compact, ~arg2.sigma-compact, result.sigma-compact]
  - [~arg1.t1, ~arg2.t1, ~result.sigma-compact, arg1.sigma-compact]
  - [~arg1.t1, ~arg2.t1, ~result.sigma-compact, arg2.sigma-compact]
  - [~arg1.t1, ~arg2.t1, ~result.countably-compact, arg1.countably-compact]
  - [~arg1.t1, ~arg2.t1, ~result.countably-compact, arg2.countably-compact]
  - [~arg1.countably-compact, ~arg2.compact, result.countably-compact]
  - [~arg1.compact, ~arg2.countably-compact, result.countably-compact]
  - [~arg1.countably-compact, ~arg2.sequentially-compact, result.countably-compact]
  - [~arg1.sequentially-compact, ~arg2.countably-compact, result.countably-compact]
conditions: [arg1.nontrivial, arg2.nonempty]
status: lean
lean: TopologyByExample.WedgeOfCopies.countablyCompactSpace_factors
lean_proof: "⟨fun h0 h1 h2 h3 ↦ by have := h0; have := h1; have := h2; have := h3; exact (TopologyByExample.WedgeOfCopies.compactSpace_iff (X := X) (L := Y)).2 ⟨h2, h3⟩, fun h0 h1 h2 ↦ by have := h0; have := h1; have := h2; exact ((TopologyByExample.WedgeOfCopies.compactSpace_iff (X := X) (L := Y)).1 h2).1, fun h0 h1 h2 ↦ by have := h0; have := h1; have := h2; exact ((TopologyByExample.WedgeOfCopies.compactSpace_iff (X := X) (L := Y)).1 h2).2, fun h0 h1 h2 h3 ↦ by have := h0; have := h1; have := h2; have := h3; exact (TopologyByExample.WedgeOfCopies.seqCompactSpace_iff (X := X) (L := Y)).2 ⟨h2, h3⟩, fun h0 h1 h2 ↦ by have := h0; have := h1; have := h2; exact ((TopologyByExample.WedgeOfCopies.seqCompactSpace_iff (X := X) (L := Y)).1 h2).1, fun h0 h1 h2 ↦ by have := h0; have := h1; have := h2; exact ((TopologyByExample.WedgeOfCopies.seqCompactSpace_iff (X := X) (L := Y)).1 h2).2, fun h0 h1 h2 h3 ↦ by have := h0; have := h1; have := h2; have := h3; exact (TopologyByExample.WedgeOfCopies.sigmaCompactSpace_iff (X := X) (L := Y)).2 ⟨h2, h3⟩, fun h0 h1 h2 ↦ by have := h0; have := h1; have := h2; exact ((TopologyByExample.WedgeOfCopies.sigmaCompactSpace_iff (X := X) (L := Y)).1 h2).1, fun h0 h1 h2 ↦ by have := h0; have := h1; have := h2; exact ((TopologyByExample.WedgeOfCopies.sigmaCompactSpace_iff (X := X) (L := Y)).1 h2).2, fun h0 h1 h2 ↦ by have := h0; have := h1; have := h2; exact (TopologyByExample.WedgeOfCopies.countablyCompactSpace_factors (X := X) (L := Y)).1, fun h0 h1 h2 ↦ by have := h0; have := h1; have := h2; exact (TopologyByExample.WedgeOfCopies.countablyCompactSpace_factors (X := X) (L := Y)).2, fun h0 h1 ↦ by have := h0; have := h1; exact TopologyByExample.WedgeOfCopies.countablyCompactSpace_of_compact_right, fun h0 h1 ↦ by have := h0; have := h1; exact TopologyByExample.WedgeOfCopies.countablyCompactSpace_of_compact_left, fun h0 h1 ↦ by have := h0; have := h1; exact TopologyByExample.WedgeOfCopies.countablyCompactSpace_of_seqCompact_right, fun h0 h1 ↦ by have := h0; have := h1; exact TopologyByExample.WedgeOfCopies.countablyCompactSpace_of_seqCompact_left⟩"
---
## Statement

Let $X$ and $L$ be [T₁ spaces](../properties/t1.md), where $X$ has at least two points and $L$ is nonempty, and let $X\bowtie L$ be the [wedge of copies](../operators/wedge-of-copies.md) of $X$ over $L$. The wedge is [compact](../properties/compact.md), [sequentially compact](../properties/sequentially-compact.md) or [σ-compact](../properties/sigma-compact.md) if and only if both $X$ and $L$ have the same property. If it is [countably compact](../properties/countably-compact.md), then so are $X$ and $L$. Conversely, the wedge is countably compact if one of the two spaces is countably compact and the other is compact or sequentially compact.

## Proof

All four properties pass to closed subspaces, and the wedge contains closed subspaces homeomorphic to $X$ and to $L$.

Conversely, the wedge is a continuous image of $X\times L$, and all four properties pass to continuous images. So it is enough to consider the product. It is compact, [sequentially compact](product-sequentially-compact.md) or [σ-compact](product-sigma-compact.md) if both factors are, and countably compact if one factor is countably compact and [the other is compact](product-countably-compact-compact-factor.md).

Let one factor be countably compact and the other sequentially compact. By symmetry let $X$ be countably compact. Let $(x_n,l_n)$ be a sequence in $X\times L$. There are $n_0<n_1<\cdots$ such that $l_{n_k}$ converges to some $l$. The sequence $(x_{n_k})_k$ has a cluster point $x$. If $V$ is a neighbourhood of $x$ and $W$ is one of $l$, then $x_{n_k}\in V$ for infinitely many $k$, and $l_{n_k}\in W$ for all large $k$. So $(x,l)$ is a cluster point of the sequence $(x_n,l_n)$. $\blacksquare$
