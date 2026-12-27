/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import Mathlib.SetTheory.Cardinal.Regular
public import Mathlib.Topology.Order.Compact

/-!
# The well-ordered line of successor cardinality

For an infinite cardinal `μ` let `Line μ` be the least ordinal of size `μ⁺`, as a type. Every
family of at most `μ` points has a strict upper bound. Proper initial segments have size at most
`μ`, and in the order topology closed initial segments are compact and open.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Cardinal Ordinal Topology

namespace TopologyByExample.OpenProblems.Resolved.SuccLine

/-- The least ordinal of size `μ⁺`. -/
@[expose] def Line (μ : Cardinal.{0}) : Type := (Order.succ μ).ord.ToType

variable {μ : Cardinal.{0}}

noncomputable instance : LinearOrder (Line μ) :=
  inferInstanceAs (LinearOrder (Order.succ μ).ord.ToType)

instance : WellFoundedLT (Line μ) :=
  inferInstanceAs (WellFoundedLT (Order.succ μ).ord.ToType)

/-- The order topology. -/
noncomputable instance : TopologicalSpace (Line μ) := Preorder.topology _

instance : OrderTopology (Line μ) := ⟨rfl⟩

theorem mk_line : #(Line μ) = Order.succ μ := mk_ord_toType _

theorem mk_Iio_le (a : Line μ) : #(Iio a) ≤ μ := by
  refine Order.lt_succ_iff.1 ?_
  have h : Cardinal.ord #(Line μ) = typeLT (Line μ) := by
    rw [mk_line]
    exact (Ordinal.type_toType _).symm
  exact (mk_Iio_lt a h).trans_eq mk_line

/-- At most `μ` points have a strict upper bound. -/
theorem exists_bound (hμ : ℵ₀ ≤ μ) {ι : Type} (hι : #ι ≤ μ) (f : ι → Line μ) :
    ∃ b, ∀ i, f i < b := by
  by_contra! h
  have h1 : (univ : Set (Line μ)) ⊆ (⋃ i, Iio (f i)) ∪ range f := fun b _ ↦ by
    obtain ⟨i, hi⟩ := h b
    rcases hi.lt_or_eq with hi | rfl
    · exact Or.inl (mem_iUnion.2 ⟨i, hi⟩)
    · exact Or.inr ⟨i, rfl⟩
  have h2 : #(Line μ) ≤ μ := by
    rw [← mk_univ]
    refine (mk_le_mk_of_subset h1).trans ((mk_union_le _ _).trans ?_)
    refine add_le_of_le hμ ?_ (mk_range_le.trans hι)
    refine (mk_iUnion_le _).trans ((mul_le_mul' hι (ciSup_le' fun i ↦ mk_Iio_le _)).trans ?_)
    exact (mul_eq_self hμ).le
  exact (Order.lt_succ μ).not_ge (mk_line.symm.le.trans h2)

theorem exists_gt' (hμ : ℵ₀ ≤ μ) (a : Line μ) : ∃ b, a < b := by
  obtain ⟨b, hb⟩ := exists_bound hμ (ι := Unit) (by simpa using one_le_aleph0.trans hμ) fun _ ↦ a
  exact ⟨b, hb ()⟩

instance nonempty : Nonempty (Line μ) :=
  mk_ne_zero_iff.1 (mk_line.trans_ne (Order.lt_succ_of_le zero_le).ne')

private theorem isCompact_Iic_aux {L : Type} [LinearOrder L] [WellFoundedLT L] [OrderBot L]
    [TopologicalSpace L] [OrderTopology L] (a : L) : IsCompact (Iic a) := by
  let _ : ConditionallyCompleteLinearOrderBot L :=
    WellFoundedLT.conditionallyCompleteLinearOrderBot L
  exact (Icc_bot (a := a)) ▸ isCompact_Icc

theorem isCompact_Iic (a : Line μ) : IsCompact (Iic a) :=
  let _ : OrderBot (Line μ) := WellFoundedLT.toOrderBot _
  isCompact_Iic_aux a

theorem isOpen_Iic (hμ : ℵ₀ ≤ μ) (a : Line μ) : IsOpen (Iic a) := by
  obtain ⟨b, hb, h⟩ := wellFounded_lt.has_min {b | a < b} (exists_gt' hμ a)
  have : Iic a = Iio b := by
    ext c
    refine ⟨fun hc ↦ lt_of_le_of_lt (mem_Iic.1 hc) (show a < b from hb), fun hc ↦ ?_⟩
    by_contra hac
    exact h c (show a < c from not_le.1 hac) hc
  rw [this]
  exact isOpen_Iio

end TopologyByExample.OpenProblems.Resolved.SuccLine
