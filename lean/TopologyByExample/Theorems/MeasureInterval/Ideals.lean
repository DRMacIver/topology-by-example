/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.MeasureInterval.Saturation
import Mathlib.MeasureTheory.Group.Prod

/-!
# Covering and uniformity numbers in a measure refinement

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Function Metric MeasureTheory
open scoped ENNReal

namespace TopologyByExample.MeasureInterval

open Cardinal hiding univ
open CardinalCharacteristics Cardinals BooleanSierpinski

variable {S : Set ℝ}

/-- The uniformity of the meagre ideal agrees with the density. -/
theorem uniformity_eq (hf : volume S ≠ ∞) (hm : NullMeasurableSet S volume)
    (hp : volume S ≠ 0) : meagreUniformityNumberOf (Space S) = nullUniformityNumber := by
  obtain ⟨D, hd, hc⟩ := exists_dense_mk_le_density (Space S)
  have hn : ¬ IsMeagre D := by
    intro h
    have hz := (meagre_iff hf).mp h
    have he := (isClosed_of_null hz).closure_eq.symm.trans hd.closure_eq
    rw [he, image_univ] at hz
    exact project_nonnull hp hz
  have hh : {κ | ∃ A : Set (Space S), ¬ IsMeagre A ∧ #A = κ}.Nonempty :=
    ⟨_, D, hn, rfl⟩
  apply le_antisymm
  · exact le_trans (csInf_le' ⟨D, hn, rfl⟩) (hc.trans (density_eq hf hm hp).le)
  obtain ⟨A, ha, hA⟩ := csInf_mem hh
  have hz : volume (project '' A) ≠ 0 := mt (meagre_iff hf).mpr ha
  exact le_trans (csInf_le' ⟨_, hz, rfl⟩) (mk_image_le.trans hA.le)

/-- Saturating a positive Lebesgue measurable set gives a conull set. -/
theorem conull_saturation {A : Set ℝ} (hm : NullMeasurableSet A volume)
    (hp : volume A ≠ 0) : volume (saturation A)ᶜ = 0 := by
  by_contra hz
  obtain ⟨B, hb, hB, he⟩ := hm.exists_measurable_subset_ae_eq
  obtain ⟨x, hx, h⟩ := meets_saturation hz hB ((measure_congr he).trans_ne hp)
  obtain ⟨q, hq⟩ := mem_iUnion.mp h
  exact hq (mem_iUnion.mpr ⟨-q, by simpa using hb hx⟩)

/-- Saturating a null set gives a null set. -/
theorem null_saturation {A : Set ℝ} (ha : volume A = 0) : volume (saturation A) = 0 := by
  exact measure_iUnion_null fun q ↦ by rwa [measure_preimage_add_right]

/-- Every null cover of the reals gives a meagre cover of the refinement.
Conversely, saturating the projections of a meagre cover and adding a
fixed null set gives a null cover of the reals of at most the same size. -/
theorem covering_eq (hf : volume S ≠ ∞) (hm : NullMeasurableSet S volume)
    (hp : volume S ≠ 0) : meagreCoveringNumberOf (Space S) = nullCoveringNumber := by
  have hn : {κ | ∃ ℱ : Set (Set ℝ), (∀ N ∈ ℱ, volume N = 0) ∧ ⋃₀ ℱ = univ ∧ #ℱ = κ}.Nonempty := by
    refine ⟨_, range (fun t : ℝ ↦ {t}), ?_, ?_, rfl⟩
    · rintro _ ⟨x, rfl⟩
      exact measure_singleton x
    · exact eq_univ_of_forall fun x ↦ mem_sUnion.mpr ⟨_, ⟨x, rfl⟩, rfl⟩
  obtain ⟨ℱ, hℱ, hcov, hk⟩ := csInf_mem hn
  let g (N : Set ℝ) := project (S := S) ⁻¹' N
  have hmg : ∀ M ∈ g '' ℱ, IsMeagre M := by
    rintro _ ⟨N, hnN, rfl⟩
    exact (meagre_iff hf).mpr (measure_mono_null (image_preimage_subset _ _) (hℱ _ hnN))
  have hcg : ⋃₀ (g '' ℱ) = univ := by
    refine eq_univ_of_forall fun x ↦ ?_
    obtain ⟨N, hN, hx⟩ := mem_sUnion.mp (hcov.symm ▸ mem_univ (project x) : project x ∈ ⋃₀ ℱ)
    exact mem_sUnion.mpr ⟨_, mem_image_of_mem g hN, hx⟩
  apply le_antisymm
  · exact le_trans (csInf_le' ⟨_, hmg, hcg, rfl⟩) (mk_image_le.trans hk.le)
  have hne : {κ | ∃ ℳ : Set (Set (Space S)), (∀ M ∈ ℳ, IsMeagre M) ∧
      ⋃₀ ℳ = univ ∧ #ℳ = κ}.Nonempty := ⟨_, _, hmg, hcg, rfl⟩
  obtain ⟨ℳ, hℳ, hc, hκ⟩ := csInf_mem hne
  let P := range (project (S := S))
  have hP : NullMeasurableSet P volume := by
    rw [show P = project '' (univ : Set (Space S)) from image_univ.symm]
    exact measurable_image hf hm isOpen_univ.baireMeasurableSet
  let f (M : Set (Space S)) := saturation (project '' M) ∪ (saturation P)ᶜ
  have hnf : ∀ N ∈ f '' ℳ, volume N = 0 := by
    rintro _ ⟨M, hM, rfl⟩
    exact measure_union_null (null_saturation ((meagre_iff hf).mp (hℳ _ hM)))
      (conull_saturation hP (project_nonnull hp))
  have hcf : ⋃₀ (f '' ℳ) = univ := by
    have hmem (x : Space S) : ∃ M ∈ ℳ, x ∈ M :=
      mem_sUnion.mp (hc.symm ▸ mem_univ x : x ∈ ⋃₀ ℳ)
    refine eq_univ_of_forall fun t ↦ ?_
    by_cases ht : t ∈ saturation P
    · obtain ⟨q, hq⟩ := mem_iUnion.mp ht
      obtain ⟨x, hx⟩ := hq
      obtain ⟨M, hM, hmM⟩ := hmem x
      exact mem_sUnion.mpr ⟨_, mem_image_of_mem f hM, Or.inl
        (mem_iUnion.mpr ⟨q, ⟨x, hmM, hx⟩⟩)⟩
    have := uncountable hp
    obtain ⟨M, hM, _⟩ := hmem (Classical.arbitrary _)
    exact mem_sUnion.mpr ⟨_, mem_image_of_mem f hM, Or.inr ht⟩
  exact le_trans (csInf_le' ⟨_, hnf, hcf, rfl⟩) (mk_image_le.trans hκ.le)

/-- The density and the uniformity of the meagre ideal both equal non(𝒩). -/
theorem density_uniformity (hf : volume S ≠ ∞) (hm : NullMeasurableSet S volume)
    (hp : volume S ≠ 0) : density (Space S) = nullUniformityNumber ∧
      meagreUniformityNumberOf (Space S) = nullUniformityNumber :=
  ⟨density_eq hf hm hp, uniformity_eq hf hm hp⟩

end TopologyByExample.MeasureInterval
