/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.SetTheory.Cardinal.Regular

/-!
# Small exceptions at a regular cardinal

We use initial ordinals as small types, and keep track of exceptions of
cardinality less than a fixed infinite cardinal.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Cardinal hiding univ
open Set Function Order

namespace TopologyByExample.WeakPPoints

/-- A small type in the initial well ordering of size `κ`. -/
abbrev Index (κ : Cardinal.{0}) := κ.ord.ToType

/-- A set of cardinality strictly less than the indicated cardinal. -/
def Below {X : Type} (κ : Cardinal.{0}) (s : Set X) : Prop := #s < κ

variable {κ : Cardinal.{0}} {X Y : Type} {s t : Set X}

theorem Below.mono (ht : Below κ t) (h : s ⊆ t) : Below κ s :=
  (mk_le_mk_of_subset h).trans_lt ht

theorem Below.image (hs : Below κ s) (f : X → Y) : Below κ (f '' s) :=
  mk_image_le.trans_lt hs

theorem Below.preimage (hs : Below κ s) {f : Y → X} (hf : Injective f) :
    Below κ (f ⁻¹' s) :=
  (mk_preimage_of_injective _ _ hf).trans_lt hs

theorem Below.union (hs : Below κ s) (ht : Below κ t) (hκ : ℵ₀ ≤ κ) : Below κ (s ∪ t) :=
  (mk_union_le _ _).trans_lt (add_lt_of_lt hκ hs ht)

theorem below_iUnion (hκ : κ.IsRegular) (hy : #Y < κ) {f : Y → Set X}
    (h : ∀ y, Below κ (f y)) : Below κ (⋃ y, f y) :=
  (card_iUnion_lt_iff_forall_of_isRegular hκ hy).mpr h

theorem below_empty (hκ : ℵ₀ ≤ κ) : Below κ (∅ : Set X) :=
  (show #(∅ : Set X) = 0 by simp).trans_lt (aleph0_pos.trans_le hκ)

theorem large_sdiff (hκ : ℵ₀ ≤ κ) (hs : κ ≤ #s) (ht : Below κ t) : κ ≤ #(s \ t : Set X) := by
  by_contra! he
  exact (show Below κ s from (Below.union he ht hκ).mono (subset_sdiff_union s t)).not_ge hs

theorem mk_index (κ : Cardinal.{0}) : #(Index κ) = κ := mk_ord_toType _

theorem mk_initial (i : Index κ) : #(Iio i) < κ :=
  (mk_Iio_lt i (by rw [mk_index, Ordinal.type_toType])).trans_eq (mk_index κ)

theorem mk_closed_initial (hκ : ℵ₀ ≤ κ) (i : Index κ) : #(Iic i) < κ :=
  (mk_Iic_lt i (by rw [mk_index, Ordinal.type_toType]) (hκ.trans_eq (mk_index κ).symm)).trans_eq
    (mk_index κ)

theorem mk_before (i : Index (succ κ)) : #(Iio i) ≤ κ :=
  lt_succ_iff.mp (mk_initial i)

theorem mk_finsets_le (hκ : ℵ₀ ≤ κ) (h : #X ≤ κ) : #(Finset X) ≤ κ := by
  classical
  exact (mk_le_of_surjective (List.toFinset_surjective (α := X))).trans
    ((mk_list_le_max X).trans (max_le hκ h))

theorem mk_pairs_le (hκ : ℵ₀ ≤ κ) (hx : #X ≤ κ) (hy : #Y ≤ κ) : #(X × Y) ≤ κ := by
  rw [mk_prod, lift_id, lift_id]
  exact mul_le_of_le hκ hx hy

theorem mk_pairs (hκ : ℵ₀ ≤ κ) (hx : #X = κ) (hy : #Y = κ) : #(X × Y) = κ := by
  rw [mk_prod, lift_id, lift_id, hx, hy, mul_eq_self hκ]

theorem index_embedding (h : #Y ≤ κ) : Nonempty (Y ↪ Index κ) :=
  (Cardinal.le_def _ _).mp (h.trans_eq (mk_index κ).symm)

theorem strict_bound (hr : κ.IsRegular) (f : Y → Index κ) (hy : #Y < κ) :
    ∃ i, ∀ y, f y < i := by
  by_contra! he
  have hc : IsCofinal (range f) := fun i ↦ by
    obtain ⟨y, h⟩ := he i
    exact ⟨f y, mem_range_self _, h⟩
  have h := Order.cof_le hc
  rw [Ordinal.cof_toType, hr.cof_ord] at h
  exact hy.not_ge (h.trans mk_range_le)

end TopologyByExample.WeakPPoints
