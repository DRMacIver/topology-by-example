/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.Power.Matching

/-!
# Products absorbed by a Banach power

A countably infinite power absorbs each Banach factor of no larger
density. Splitting off such powers gives a product decomposition with a
prescribed family of factors.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology Function Cardinal TopologicalSpace

namespace TopologyByExample.Banach

open Cardinals

universe u v w z

variable {I : Type u} {J : Type v} {X : I → Type w} {F : Type z}
  [∀ i, NormedAddCommGroup (X i)] [∀ i, NormedSpace ℝ (X i)] [∀ i, CompleteSpace (X i)]
  [NormedAddCommGroup F] [NormedSpace ℝ F] [CompleteSpace F]

/-- A countably infinite power absorbs a Banach space of no higher
density, even when the power itself is not normable. -/
theorem nat_power_absorbs {E : Type w} [NormedAddCommGroup E] [NormedSpace ℝ E]
    [CompleteSpace E] [Nontrivial F] (hd : lift.{z} (density E) ≤ lift.{w} (density F)) :
    Nonempty (((ℕ → F) × E) ≃ₜ (ℕ → F)) := by
  by_cases hs : SeparableSpace F
  · have he : SeparableSpace E := by
      rw [density_eq_aleph0_iff.mpr hs, lift_aleph0, lift_le_aleph0] at hd
      exact density_eq_aleph0_iff.mp (hd.antisymm (aleph0_le_density _))
    exact homeomorph_prod (infiniteDimensional_power_iff.mpr
      ⟨inferInstance, inferInstance, .inl inferInstance⟩)
  have hi := infiniteDimensional_of_not_separable hs
  obtain ⟨e⟩ := banach_homeomorph_power hi ℕ
  obtain ⟨g⟩ := (banach_homeomorph_prod_iff hi).mpr hd
  exact ⟨(e.prodCongr (.refl _)).trans (g.trans e.symm)⟩

/-- Under the index and density bounds an infinite-dimensional
Banach power absorbs the entire product. -/
theorem power_absorbs_pi (hj : ¬ FiniteDimensional ℝ (J → F))
    (hc : lift.{v} (card I) ≤ lift.{u} (card J))
    (hd : ∀ i, lift.{z} (density (X i)) ≤ lift.{w} (density F)) :
    Nonempty (((J → F) × (∀ i, X i)) ≃ₜ (J → F)) := by
  obtain ⟨_, _, h⟩ := infiniteDimensional_power_iff.mp hj
  obtain ⟨e⟩ := banach_bundle_power h
  rw [← mk_prod_nat_eq_card (I := J)] at hc
  obtain ⟨f⟩ := lift_mk_le'.mp ((lift_le.mpr (mk_le_card I)).trans hc)
  obtain ⟨g⟩ := absorb_pi_of_embedding f (fun i ↦ nat_power_absorbs (hd i))
  exact ⟨(e.prodCongr (.refl _)).trans (g.trans e.symm)⟩

end TopologyByExample.Banach
