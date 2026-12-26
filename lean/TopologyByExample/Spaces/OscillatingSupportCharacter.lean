/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.OscillatingSupportOpens
public import TopologyByExample.Spaces.OscillatingSupportSize
public import TopologyByExample.Theorems.PiBases
import TopologyByExample.Cardinals.StandardOrdinals

/-!
# Local π-character of the oscillating supports

Every rank-zero column must occur among the coordinates forced by
members of a local π-base. Each member forces only finitely many.
This attains the weight of the ambient cube at every point.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology TopologicalSpace Cardinal

namespace TopologyByExample.OscillatingSupports

open Cardinals Sapirovskii

/-- The ambient cube has a basis of size at most continuum. -/
theorem weight_le : weight Space ≤ 𝔠 :=
  (weight_subtype_le points).trans (Standard.weight_power_le labels_le_continuum
    ((weight_eq_aleph0_iff.mpr inferInstance).trans_le aleph0_le_continuum))

/-- Finite cylinders restrict to a basis of size at most continuum. -/
theorem weightAtMostContinuum : WeightAtMostContinuum Space :=
  ⟨(weight_le_iff aleph0_le_continuum).mp weight_le⟩

private theorem bottom_size : 𝔠 ≤ #{d : Label | d.1 = ⊥} := by
  let f (q : Code) : {d : Label | d.1 = ⊥} := ⟨(⊥, q), rfl⟩
  have hf : Function.Injective f := fun _ _ h ↦ congrArg (fun x ↦ x.val.2) h
  have hq : #Code = 𝔠 := by
    change #((ℕ × Bool × ℕ) → Bool) = 𝔠
    rw [← power_def, mk_bool, mk_eq_aleph0, two_power_aleph0]
  exact hq.symm.trans_le (mk_le_of_injective hf)

/-- Every point has local π-character continuum. -/
theorem localPiCharacter_eq (x : Space) : localPiCharacter Space x = 𝔠 := by
  apply le_antisymm
  · have h : localPiCharacter Space x ≤ piCharacter Space :=
      (le_ciSup bddAbove_of_small x).trans (le_max_right _ _)
    exact h.trans ((piCharacter_le_character _).trans ((character_le_weight _).trans weight_le))
  rw [localPiCharacter_eq_topPiCharacterAt]
  apply le_topPiCharacterAt_iff.mpr
  intro B hB
  choose K hk he using fun U : B ↦ free_columns (hB.1 _ U.property).1 (hB.1 _ U.property).2
  have hs : {d : Label | d.1 = ⊥} ⊆ ⋃ U : B, K U := by
    rintro ⟨α, q⟩ (h : α = ⊥)
    subst α
    let d : Label := (⊥, q)
    have hc : Continuous (fun y : Space ↦ y.val d) :=
      (continuous_apply d).comp continuous_subtypeVal
    have ho : IsOpen {y : Space | y.val d = x.val d} :=
      (isOpen_discrete ({x.val d} : Set Bool)).preimage hc
    obtain ⟨U, hu, hsub⟩ := hB.2 _ ho rfl
    apply mem_iUnion.mpr
    refine ⟨⟨U, hu⟩, ?_⟩
    by_contra hn
    obtain ⟨y, hy, heq⟩ := he ⟨U, hu⟩ d (valid_bottom q) hn (!x.val d)
    exact (Bool.not_eq_self _).mp (heq.symm.trans (hsub hy))
  have hl := bottom_size.trans ((mk_le_mk_of_subset hs).trans (mk_iUnion_le _))
  have hk' : (⨆ U : B, #(K U)) ≤ ℵ₀ :=
    ciSup_le' fun U ↦ le_aleph0_iff_set_countable.mpr (hk U).countable
  have hω : ℵ₀ ≤ max ℵ₀ #B := le_max_left _ _
  have h := hl.trans ((mul_le_mul' (le_max_right _ _) (hk'.trans hω)).trans_eq (mul_eq_self hω))
  exact (le_max_iff.mp h).resolve_left aleph0_lt_continuum.not_ge

/-- In particular there is no countable local π-base. -/
theorem not_countablePiCharacter : ¬CountablePiCharacter Space := by
  intro h
  obtain ⟨x⟩ := nonempty
  have he := topPiCharacterAt_le_aleph0_iff.mpr (h.out x)
  rw [← localPiCharacter_eq_topPiCharacterAt, localPiCharacter_eq] at he
  exact aleph0_lt_continuum.not_ge he

/-- The weight reaches the upper bound of the full cube. -/
theorem weight_eq : weight Space = 𝔠 := by
  obtain ⟨x⟩ := nonempty
  have h : localPiCharacter Space x ≤ piCharacter Space :=
    (le_ciSup bddAbove_of_small x).trans (le_max_right _ _)
  rw [localPiCharacter_eq] at h
  exact le_antisymm weight_le (h.trans ((piCharacter_le_character _).trans (character_le_weight _)))

end TopologyByExample.OscillatingSupports
