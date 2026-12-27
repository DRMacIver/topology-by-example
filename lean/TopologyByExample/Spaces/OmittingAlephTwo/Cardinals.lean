/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.SetTheory.Cardinal.Regular
public import Mathlib.SetTheory.Cardinal.Continuum

/-!
# Two successive regular cardinals

We use small well-orders of types `ω₁` and `ω₂`. The latter indexes both the stages
of the construction and the coordinates of branches.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Cardinal hiding univ
open Set Function

namespace TopologyByExample.OmittingAlephTwo

/-- Indices of a family of branches whose closure is to be large. -/
abbrev Idx := (aleph.{0} 1).ord.ToType

/-- Indices of the construction. -/
abbrev Stage := (aleph.{0} 2).ord.ToType

theorem mk_idx : #Idx = ℵ₁ := by
  rw [mk_toType, card_ord]

theorem mk_stage : #Stage = aleph 2 := by
  rw [mk_toType, card_ord]

theorem succ_aleph_one : Order.succ (ℵ₁ : Cardinal.{0}) = aleph 2 := by
  rw [succ_aleph, one_add_one_eq_two]

theorem one_lt_two : (ℵ₁ : Cardinal.{0}) < aleph 2 :=
  succ_aleph_one ▸ Order.lt_succ (ℵ₁ : Cardinal.{0})

theorem countable_idx_Iio (i : Idx) : (Iio i).Countable := by
  have h := mk_Iio_lt i (by rw [mk_idx, Ordinal.type_toType])
  rwa [mk_idx, lt_aleph_one_iff, le_aleph0_iff_set_countable] at h

theorem mk_stage_Iic (a : Stage) : #(Iic a) ≤ ℵ₁ := by
  have h := mk_Iic_lt a (by rw [mk_stage, Ordinal.type_toType])
    (by rw [mk_stage]; exact aleph0_le_aleph _)
  exact Order.lt_succ_iff.mp (h.trans_eq (mk_stage.trans succ_aleph_one.symm))

theorem mk_stage_Iio (a : Stage) : #(Iio a) ≤ ℵ₁ :=
  (mk_le_mk_of_subset Iio_subset_Iic_self).trans (mk_stage_Iic a)

theorem idx_uncountable : ¬(univ : Set Idx).Countable := by
  rw [← le_aleph0_iff_set_countable, mk_univ, mk_idx]
  exact (aleph_one_le_iff.mp le_rfl).not_ge

theorem mk_prod_one {X Y : Type} (hx : #X ≤ ℵ₁) (hy : #Y ≤ ℵ₁) : #(X × Y) ≤ ℵ₁ := by
  rw [mk_prod, lift_id, lift_id]
  exact mul_le_of_le (aleph0_le_aleph _) hx hy

theorem mk_finset_one {X : Type} (hx : #X ≤ ℵ₁) : #(Finset X) ≤ ℵ₁ := by
  cases finite_or_infinite X with
  | inl h => exact mk_le_aleph0.trans (aleph0_le_aleph _)
  | inr h => rwa [mk_finset_of_infinite]

/-- Any family of at most `ℵ₁` ordinals below `ω₂` has a strict upper bound there. -/
theorem stage_bound {X : Type} (hx : #X ≤ ℵ₁) (f : X → Stage) : ∃ b, ∀ x, f x < b := by
  by_contra! h
  have he : (⋃ x, Iic (f x)) = univ := eq_univ_of_forall fun a ↦
    mem_iUnion.mpr (h a)
  have hr : (aleph.{0} 2).IsRegular := by
    simpa only [one_add_one_eq_two] using isRegular_aleph_add_one (1 : Ordinal.{0})
  have hc := (card_iUnion_lt_iff_forall_of_isRegular (t := fun x ↦ Iic (f x)) hr
    (hx.trans_lt one_lt_two)).mpr fun x ↦ (mk_stage_Iic _).trans_lt one_lt_two
  rw [he, mk_univ, mk_stage] at hc
  exact lt_irrefl _ hc

end TopologyByExample.OmittingAlephTwo
