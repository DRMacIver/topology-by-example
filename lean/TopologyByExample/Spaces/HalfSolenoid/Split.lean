/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.HalfSolenoid.Group

/-!
# Overlapping incomparable continua in every nontrivial solenoid continuum

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.HalfSolenoid

open Set Filter Topology TopologicalSpace
open scoped unitInterval
open Function

theorem contains_arc {K : Set S} (hk : IsCompact K) (hp : IsConnected K)
    (hn : K.Nontrivial) : ∃ f : C(I, S), Injective f ∧ range f ⊆ K := by
  by_cases h : K = univ
  · exact ⟨DyadicSolenoid.arcMap, DyadicSolenoid.injective_arcMap, h.symm ▸ subset_univ _⟩
  obtain ⟨e⟩ := DyadicSolenoid.proper_subcontinuum_is_arc hk hp h hn
  exact ⟨⟨fun t ↦ (e.symm t).val, continuous_subtypeVal.comp e.symm.continuous⟩,
    Subtype.val_injective.comp e.symm.injective,
    by rintro _ ⟨t, rfl⟩; exact (e.symm t).property⟩

theorem split {K : Set S} (hk : IsCompact K) (hp : IsConnected K) (hn : K.Nontrivial) :
    ∃ A B : Set S, A ⊆ K ∧ B ⊆ K ∧ IsCompact A ∧ IsConnected A ∧ IsCompact B ∧
      IsConnected B ∧ (A ∩ B).Nonempty ∧ ¬ A ⊆ B ∧ ¬ B ⊆ A := by
  obtain ⟨f, hf, hs⟩ := contains_arc hk hp hn
  obtain ⟨t, h₁, h₂⟩ := exists_between (show (0 : I) < 1 from zero_lt_one)
  refine ⟨f '' Icc 0 t, f '' Icc t 1, (image_subset_range _ _).trans hs,
    (image_subset_range _ _).trans hs, isCompact_Icc.image f.continuous,
    (isConnected_Icc h₁.le).image _ f.continuous.continuousOn, isCompact_Icc.image f.continuous,
    (isConnected_Icc h₂.le).image _ f.continuous.continuousOn,
    ⟨f t, mem_image_of_mem _ (right_mem_Icc.mpr h₁.le),
      mem_image_of_mem _ (left_mem_Icc.mpr h₂.le)⟩, ?_, ?_⟩
  · exact fun h ↦ h₁.not_ge (((image_subset_image_iff hf).mp h)
      (left_mem_Icc.mpr h₁.le)).1
  · exact fun h ↦ h₂.not_ge (((image_subset_image_iff hf).mp h)
      (right_mem_Icc.mpr h₂.le)).2

end TopologyByExample.HalfSolenoid
