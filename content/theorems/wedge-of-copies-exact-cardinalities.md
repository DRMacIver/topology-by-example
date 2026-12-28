---
name: Wedges of copies of cardinality $\aleph_1$ or $2^{\mathfrak c}$
kind: transfer
operator: wedge-of-copies
lean_universe: shared
conditions: [arg1.nontrivial, arg2.nonempty]
clauses:
  - [~arg1.countable, ~arg2.cardinality-aleph-one, result.cardinality-aleph-one]
  - [~arg1.cardinality-aleph-one, ~arg2.countable, result.cardinality-aleph-one]
  - [~arg1.cardinality-aleph-one, ~arg2.cardinality-aleph-one, result.cardinality-aleph-one]
  - [~result.cardinality-aleph-one, arg1.cardinality-aleph-one, arg2.cardinality-aleph-one]
  - [~result.cardinality-aleph-one, arg1.countable, arg1.cardinality-aleph-one]
  - [~result.cardinality-aleph-one, arg2.countable, arg2.cardinality-aleph-one]
  - [~arg1.cardinality-at-most-2-to-c, ~arg2.cardinality-2-to-c, result.cardinality-2-to-c]
  - [~arg1.cardinality-2-to-c, ~arg2.cardinality-at-most-2-to-c, result.cardinality-2-to-c]
  - [~result.cardinality-2-to-c, arg1.cardinality-2-to-c, arg2.cardinality-2-to-c]
status: lean
lean: TopologyByExample.WedgeOfCopies.mk_eq_iff
lean_proof: >-
  let e := TopologyByExample.WedgeOfCopies.mk_eq_iff (X := X) (L := Y) (Cardinal.aleph0_le_aleph 1);
  let f := TopologyByExample.WedgeOfCopies.mk_eq_iff (X := X) (L := Y) (Cardinal.aleph0_le_continuum.trans (Cardinal.cantor _).le);
  ⟨fun h k ↦ e.mpr ⟨(Cardinal.mk_le_aleph0_iff.mpr h).trans (Cardinal.aleph0_le_aleph 1),k.le,.inr k⟩,
  fun h k ↦ e.mpr ⟨h.le,(Cardinal.mk_le_aleph0_iff.mpr k).trans (Cardinal.aleph0_le_aleph 1),.inl h⟩,
  fun h k ↦ e.mpr ⟨h.le,k.le,.inl h⟩, fun h ↦ (e.mp h).2.2,
  fun h ↦ (e.mp h).1.lt_or_eq.imp_left (fun t ↦ Cardinal.mk_le_aleph0_iff.mp (Cardinal.lt_aleph_one_iff.mp t)),
  fun h ↦ (e.mp h).2.1.lt_or_eq.imp_left (fun t ↦ Cardinal.mk_le_aleph0_iff.mp (Cardinal.lt_aleph_one_iff.mp t)),
  fun h k ↦ f.mpr ⟨h,k.le,.inr k⟩, fun h k ↦ f.mpr ⟨h.le,k,.inl h⟩,
  fun h ↦ (f.mp h).2.2⟩
---
## Statement

Let $X$ have at least two points and $L$ be nonempty. For $\kappa$ equal to either [$\aleph_1$](../properties/cardinality-aleph-one.md) or [$2^{\mathfrak c}$](../properties/cardinality-2-to-c.md), the [wedge of copies](../operators/wedge-of-copies.md) $X\bowtie L$ has cardinality $\kappa$ if and only if both factors have cardinality at most $\kappa$ and at least one has cardinality $\kappa$.

## Proof

The wedge contains injections of both factors and is an image of their product, so
$$
\max(|X|,|L|)\le |X\bowtie L|\le |X|\cdot |L|.
$$
The bounds agree whenever at least one factor is infinite. $\blacksquare$
