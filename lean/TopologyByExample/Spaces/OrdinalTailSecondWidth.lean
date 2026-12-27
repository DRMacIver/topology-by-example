/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.OrdinalTailSum
public import TopologyByExample.Spaces.OrdinalTailWeight

/-!
# Countable coordinate tests on the second uncountable cardinal

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Cardinal

namespace TopologyByExample.OrdinalTail

open RankedP ThinBranch
open scoped symmDiff

open PLotsSpace

theorem double_size : #(OmegaTwo ⊕ₗ OmegaTwo) = Order.succ ℵ₁ := by
  change #(OmegaTwo ⊕ OmegaTwo) = _
  rw [mk_sum, lift_id, add_eq_self (aleph0_le_mk _), second_size]

theorem middle_size : #(OmegaTwo ⊕ₗ OmegaOne) = Order.succ ℵ₁ := by
  change #(OmegaTwo ⊕ OmegaOne) = _
  rw [mk_sum, lift_id, lift_id, second_size, omega_card,
    add_eq_left (aleph0_lt_aleph_one.le.trans (Order.le_succ _)) (Order.le_succ _)]

theorem second_tests :
    ∃ C : Set (Set OmegaTwo), #C ≤ Order.succ ℵ₁ ∧ (∀ S ∈ C, S.Countable) ∧
      ∀ K : Set OmegaTwo, K.Countable → ∃ S ∈ C, K ⊆ S := by
  let e (b : OmegaTwo) := Classical.choice ((Cardinal.le_def (Iio b) OmegaOne).mp
    ((slim_second b).trans_eq omega_card.symm))
  let A (b : OmegaTwo) (i : OmegaOne) :=
    Subtype.val '' (e b ⁻¹' Iic i)
  refine ⟨⋃ b, range (A b), ?_, ?_, fun K hk ↦ ?_⟩
  · apply (mk_iUnion_le _).trans
    exact mul_le_of_le (aleph0_lt_aleph_one.le.trans first_lt_second.le) second_size.le
      (ciSup_le' fun b ↦ mk_range_le.trans (omega_card.trans_le first_lt_second.le))
  · intro S hs
    obtain ⟨b, i, rfl⟩ := mem_iUnion.mp hs
    exact ((OmegaOne.countable_Iic i).preimage (e b).injective).image _
  obtain ⟨b, hb⟩ := above_countable long_second.not_short hk
  let f (k : K) : OmegaOne := e b ⟨k.val, hb k.val k.property⟩
  have := hk.to_subtype
  obtain ⟨i, hi⟩ := OmegaOne.bddAbove_of_countable (countable_range f)
  exact ⟨A b i, mem_iUnion.mpr ⟨_, mem_range_self i⟩, fun k h ↦
    ⟨⟨k, hb k h⟩, hi (mem_range_self (⟨k, h⟩ : K)), rfl⟩⟩

theorem second_width {I : Type} [Uncountable I] (hi : #I = Order.succ ℵ₁) :
    width I = Order.succ ℵ₁ := by
  obtain ⟨e⟩ := Cardinal.eq.mp (((node_size I).trans hi).trans second_size.symm)
  obtain ⟨C, hc, hs, ht⟩ := second_tests
  let f (S : Set OmegaTwo) := e ⁻¹' S
  have hh : Tests (f '' C) := by
    refine ⟨?_, fun K hk ↦ ?_⟩
    · rintro _ ⟨S, hS, rfl⟩
      exact (hs S hS).preimage e.injective
    obtain ⟨S, hS, h⟩ := ht _ (hk.image e)
    exact ⟨_, mem_image_of_mem _ hS, fun _ hK ↦ h (mem_image_of_mem _ hK)⟩
  exact le_antisymm (hh.le.trans (mk_image_le.trans hc)) (hi.symm.trans_le (width_lower I))

end TopologyByExample.OrdinalTail
