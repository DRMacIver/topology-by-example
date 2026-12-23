---
name: The cardinality of wedges of copies
kind: transfer
operator: wedge-of-copies
lean_universe: shared
clauses:
  - [~arg1.countable, ~arg2.countable, result.countable]
  - [~result.countable, arg1.countable]
  - [~result.countable, arg2.countable]
  - [~arg1.cardinality-less-than-c, ~arg2.cardinality-less-than-c, result.cardinality-less-than-c]
  - [~result.cardinality-less-than-c, arg1.cardinality-less-than-c]
  - [~result.cardinality-less-than-c, arg2.cardinality-less-than-c]
  - [~arg1.cardinality-at-most-c, ~arg2.cardinality-at-most-c, result.cardinality-at-most-c]
  - [~result.cardinality-at-most-c, arg1.cardinality-at-most-c]
  - [~result.cardinality-at-most-c, arg2.cardinality-at-most-c]
  - [~arg1.cardinality-at-most-2-to-c, ~arg2.cardinality-at-most-2-to-c, result.cardinality-at-most-2-to-c]
  - [~result.cardinality-at-most-2-to-c, arg1.cardinality-at-most-2-to-c]
  - [~result.cardinality-at-most-2-to-c, arg2.cardinality-at-most-2-to-c]
  - [~arg1.cardinality-c, ~arg2.cardinality-at-most-c, result.cardinality-c]
  - [~arg1.cardinality-at-most-c, ~arg2.cardinality-c, result.cardinality-c]
conditions: [arg1.nontrivial, arg2.nonempty]
status: lean
lean: TopologyByExample.WedgeOfCopies.mk_le_iff
lean_proof: "⟨fun h0 h1 ↦ by have := h0; have := h1; exact (TopologyByExample.WedgeOfCopies.countable_iff (X := X) (L := Y)).2 ⟨h0, h1⟩, fun h0 ↦ by have := h0; exact ((TopologyByExample.WedgeOfCopies.countable_iff (X := X) (L := Y)).1 h0).1, fun h0 ↦ by have := h0; exact ((TopologyByExample.WedgeOfCopies.countable_iff (X := X) (L := Y)).1 h0).2, fun h0 h1 ↦ by have := h0; have := h1; exact (TopologyByExample.WedgeOfCopies.mk_lt_iff (X := X) (L := Y)).2 ⟨h0, h1⟩, fun h0 ↦ by have := h0; exact ((TopologyByExample.WedgeOfCopies.mk_lt_iff (X := X) (L := Y)).1 h0).1, fun h0 ↦ by have := h0; exact ((TopologyByExample.WedgeOfCopies.mk_lt_iff (X := X) (L := Y)).1 h0).2, fun h0 h1 ↦ by have := h0; have := h1; exact (TopologyByExample.WedgeOfCopies.mk_le_iff (X := X) (L := Y) Cardinal.aleph0_le_continuum).2 ⟨h0, h1⟩, fun h0 ↦ by have := h0; exact ((TopologyByExample.WedgeOfCopies.mk_le_iff (X := X) (L := Y) Cardinal.aleph0_le_continuum).1 h0).1, fun h0 ↦ by have := h0; exact ((TopologyByExample.WedgeOfCopies.mk_le_iff (X := X) (L := Y) Cardinal.aleph0_le_continuum).1 h0).2, fun h0 h1 ↦ by have := h0; have := h1; exact (TopologyByExample.WedgeOfCopies.mk_le_iff (X := X) (L := Y) (Cardinal.aleph0_le_continuum.trans (Cardinal.cantor _).le)).2 ⟨h0, h1⟩, fun h0 ↦ by have := h0; exact ((TopologyByExample.WedgeOfCopies.mk_le_iff (X := X) (L := Y) (Cardinal.aleph0_le_continuum.trans (Cardinal.cantor _).le)).1 h0).1, fun h0 ↦ by have := h0; exact ((TopologyByExample.WedgeOfCopies.mk_le_iff (X := X) (L := Y) (Cardinal.aleph0_le_continuum.trans (Cardinal.cantor _).le)).1 h0).2, fun h0 h1 ↦ by have := h0; have := h1; exact TopologyByExample.WedgeOfCopies.mk_eq_continuum h0.le h1 (.inl h0), fun h0 h1 ↦ by have := h0; have := h1; exact TopologyByExample.WedgeOfCopies.mk_eq_continuum h0 h1.le (.inr h1)⟩"
---
## Statement

Let $X$ be a space with at least two points, let $L$ be a nonempty space, and let $X\bowtie L$ be the [wedge of copies](../operators/wedge-of-copies.md) of $X$ over $L$. The wedge is [countable](../properties/countable.md), has [cardinality less than $\mathfrak c$](../properties/cardinality-less-than-c.md), has [cardinality at most $\mathfrak c$](../properties/cardinality-at-most-c.md) or has [cardinality at most $2^{\mathfrak c}$](../properties/cardinality-at-most-2-to-c.md) if and only if both $X$ and $L$ have the same property. If one of the two spaces has [cardinality $\mathfrak c$](../properties/cardinality-c.md) and the other has cardinality at most $\mathfrak c$, then the wedge has cardinality $\mathfrak c$.

## Proof

The wedge contains copies of $X$ and of $L$, and it is an image of the set $X\times L$. So
$$
\max(|X|,|L|)\le|X\bowtie L|\le|X|\cdot|L|.
$$
If $|X|$ and $|L|$ are at most $\kappa$, for an infinite cardinal $\kappa$, then so is their product. If both are less than $\mathfrak c$, then so is their product, since it is finite or equal to the larger of the two. This gives all claims. $\blacksquare$
