/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.MeasureInterval.Saturation
public import TopologyByExample.Theorems.MeasureInterval.Normal
public import TopologyByExample.Theorems.BooleanSierpinski.Classification
import Mathlib.MeasureTheory.Group.Prod

/-!
# Detecting Sierpiński sets in a fixed measure refinement

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Function Metric MeasureTheory
open scoped ENNReal

namespace TopologyByExample.MeasureInterval

open SetTheory BooleanSierpinski SelectionPrinciples BooleanTrace

/-- All rational translates together still meet each null set countably. -/
theorem saturation_countable_inter {A : Set ℝ} (ha : IsSierpinskiSet A)
    (N : Set ℝ) (hn : volume N = 0) : (saturation A ∩ N).Countable := by
  unfold saturation
  rw [iUnion_inter]
  refine countable_iUnion fun q ↦ ?_
  have h : volume ((· + -(q : ℝ)) ⁻¹' N) = 0 := by rwa [measure_preimage_add_right]
  have hi : Injective (· + (q : ℝ)) := add_left_injective _
  refine ((ha.2 _ h).preimage hi).mono ?_
  intro x hx
  refine ⟨hx.1, ?_⟩
  simpa using hx.2

variable {S : Set ℝ}

/-- In the measure refinement of any Lebesgue measurable set of
positive finite measure, an uncountable subspace of countable extent
exists exactly when a dense hereditarily Hurewicz subspace exists.
Both are equivalent to existence of a Sierpiński set. -/
theorem lindelof_tests (hf : volume S ≠ ∞) (hm : NullMeasurableSet S volume)
    (hp : volume S ≠ 0) : List.TFAE [ExistsSierpinskiSet,
      ∃ D : Set (Space S), Dense D ∧ ∀ T : Set D, Hurewicz T,
      ∃ D : Set (Space S), Dense D ∧ LindelofSpace D,
      ∃ D : Set (Space S), ¬ D.Countable ∧
        ∀ B : Set D, ¬ B.Countable → ∃ x, AccPt x (𝓟 B)] := by
  tfae_have 1 → 2 := by
    rintro ⟨A, ha⟩
    have hA : volume A ≠ 0 := fun h ↦ ha.1 (by simpa using ha.2 A h)
    let D := (project (S := S)) ⁻¹' saturation A
    have he : EventuallyFinite D := by
      refine selection_of_countable_inter hf (IsEmbedding.subtypeVal (p := (· ∈ D))) ?_
      intro N hn
      apply (saturation_countable_inter ha N hn).mono
      rintro _ ⟨⟨x, rfl⟩, hx⟩
      exact ⟨x.property, hx⟩
    exact ⟨D, dense_saturation hf hm hA, EventuallyFinite.subspace he⟩
  tfae_have 2 → 3 := by
    rintro ⟨D, hd, hh⟩
    exact ⟨D, hd, isLindelof_univ_iff.mp (isLindelof_iff_lindelofSpace.mpr
      (hh univ).lindelof)⟩
  tfae_have 3 → 4 := by
    rintro ⟨D, hd, hl⟩
    exact ⟨D, fun hc ↦ not_separable hp ⟨⟨D, hc, hd⟩⟩, countableExtent_of_lindelofSpace⟩
  tfae_have 4 → 1 := by
    rintro ⟨D, hu, hext⟩
    let e := (Subtype.val : D → Space S)
    have he : IsEmbedding e := .subtypeVal
    refine ⟨range (project ∘ e), ?_, fun _ hn ↦ countable_inter_of_extent he hext hn⟩
    rw [range_comp, Subtype.range_val]
    exact fun hc ↦ hu (countable_of_injective_of_countable_image project_injective.injOn hc)
  tfae_finish

/-- A strongly Choquet subspace of countable extent is countable. -/
theorem countable_of_strong_extent (hf : volume S ≠ ∞) {Y : Type} [TopologicalSpace Y]
    {e : Y → Space S} (he : IsEmbedding e) [h : StronglyChoquetSpace Y]
    (hx : ∀ B : Set Y, ¬ B.Countable → ∃ x, AccPt x (𝓟 B)) : Countable Y := by
  have hm := (strong_iff hf he).mp h
  obtain ⟨B, hb, hB, hq⟩ := hm.exists_measurable_subset_ae_eq
  have hz : volume B = 0 := by
    by_contra hn
    obtain ⟨D, hc, hd, hD, _⟩ := supported_discrete hf he hb hB hn
    exact Cardinal.aleph0_lt_continuum.not_ge
      (hD ▸ (countableExtent_iff.mp hx D hc hd).le_aleph0)
  have hd := discrete_of_null he ((measure_congr hq).symm.trans hz)
  exact countable_univ_iff.mp (countableExtent_iff.mp hx _ isClosed_univ .univ)

end TopologyByExample.MeasureInterval
