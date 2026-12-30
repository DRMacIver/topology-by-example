/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.BooleanSierpinski.Null
public import TopologyByExample.Theorems.BooleanSierpinski.Selection
public import TopologyByExample.Theorems.SparseTwin013

/-!
# A countable extent criterion for subspaces of measure traces

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Function Metric MeasureTheory
open scoped ENNReal

namespace TopologyByExample.BooleanSierpinski

open BooleanTrace SelectionPrinciples

variable {S : Set ℝ} {Y : Type} [TopologicalSpace Y] {e : Y → Space S}

/-- For common points of a sequence of open families in a subspace,
there are eventual finite selections outside a set with null image. -/
theorem ae_selection_one (hf : volume S ≠ ∞) (he : IsInducing e) {I : ℕ → Type}
    (U : ∀ k, I k → Set Y) (ho : ∀ k i, IsOpen (U k i)) :
    ∃ F : ∀ k, Finset (I k),
      volume ((project ∘ e) '' {y | (∀ k, ∃ i, y ∈ U k i) ∧
        ¬ ∀ᶠ k in atTop, ∃ i ∈ F k, y ∈ U k i}) = 0 := by
  choose V hv heq using fun k i ↦ he.isOpen_iff.mp (ho k i)
  obtain ⟨F, ha⟩ := ae_selection hf 1
    (fun k i ↦ (fun t : Fin 1 → Space S ↦ t 0) ⁻¹' V k i)
    (fun k i ↦ (hv k i).preimage (continuous_apply 0))
  have hb := (volume_preserving_funUnique (Fin 1) ℝ).symm.quasiMeasurePreserving.ae ha
  refine ⟨F, measure_eq_zero_iff_ae_notMem.mpr ?_⟩
  filter_upwards [hb] with z hz
  rintro ⟨y, ⟨hy, hn⟩, rfl⟩
  simp only [← heq, mem_preimage] at hy hn
  exact hn (hz (fun _ ↦ e y) rfl hy)

/-- Every null projection in a subspace is closed and discrete. -/
theorem closed_discrete_of_null (he : IsEmbedding e) {D : Set Y}
    (hz : volume ((project ∘ e) '' D) = 0) : IsClosed D ∧ IsDiscrete D := by
  apply isClosed_and_isDiscrete_iff_forall_not_accPt.mpr
  intro y h
  have hz' : volume (project '' (e '' (D \ {y}))) = 0 := by
    rw [image_image]
    exact measure_mono_null (image_mono sdiff_subset) hz
  have hc := (isClosed_of_null hz').preimage he.continuous
  rw [preimage_image_eq _ he.injective] at hc
  rw [accPt_principal_iff_nhdsWithin, ← mem_closure_iff_nhdsWithin_neBot, hc.closure_eq] at h
  exact h.2 rfl

/-- Countable extent forces countable intersection with every null test. -/
theorem countable_inter_of_extent (he : IsEmbedding e)
    (h : ∀ D : Set Y, ¬ D.Countable → ∃ x, AccPt x (𝓟 D)) {N : Set ℝ}
    (hn : volume N = 0) : (range (project ∘ e) ∩ N).Countable := by
  have hz := measure_mono_null (image_preimage_subset (project ∘ e) N) hn
  obtain ⟨hc, hd⟩ := closed_discrete_of_null he hz
  apply ((countableExtent_iff.mp h _ hc hd).image (project ∘ e)).mono
  rintro _ ⟨⟨y, rfl⟩, hy⟩
  exact ⟨_, hy, rfl⟩

/-- Finite selections missing only a countable exceptional set can be
enlarged by covering the first k exceptional points at stage k. -/
theorem selection_of_countable_inter (hf : volume S ≠ ∞) (he : IsEmbedding e)
    (h : ∀ N : Set ℝ, volume N = 0 → (range (project ∘ e) ∩ N).Countable) :
    EventuallyFinite Y := by
  classical
  intro I U ho
  obtain ⟨F, hz⟩ := ae_selection_one hf he.isInducing U ho
  let D := {y | (∀ k, ∃ i, y ∈ U k i) ∧ ¬ ∀ᶠ k in atTop, ∃ i ∈ F k, y ∈ U k i}
  have hd : D.Countable := by
    apply countable_of_injective_of_countable_image (project_injective.comp he.injective).injOn
    apply (h _ hz).mono
    rintro _ ⟨y, hy, rfl⟩
    exact ⟨mem_range_self _, mem_image_of_mem _ hy⟩
  have : Countable D := hd.to_subtype
  choose g hg using fun (y : D) k ↦ y.property.1 k
  obtain ⟨a, ha⟩ := exists_surjective_nat (Option D)
  let V (k j : ℕ) := Option.elim (a j) (F k) fun b ↦ {g b k}
  refine ⟨fun k ↦ F k ∪ (Finset.range k).biUnion (V k), fun y hy ↦ ?_⟩
  by_cases hb : y ∈ D
  · let b : D := ⟨y, hb⟩
    obtain ⟨j, hj⟩ := ha (some b)
    filter_upwards [eventually_gt_atTop j] with k hk
    refine ⟨g b k, Finset.mem_union_right _ (Finset.mem_biUnion.mpr
      ⟨j, Finset.mem_range.mpr hk, ?_⟩), hg b k⟩
    simp [V, hj]
  have ht : ∀ᶠ k in atTop, ∃ i ∈ F k, y ∈ U k i := not_not.mp fun hn ↦ hb ⟨hy, hn⟩
  filter_upwards [ht] with k ⟨i, hi, hm⟩
  exact ⟨i, Finset.mem_union_left _ hi, hm⟩

/-- In every subspace, countable extent implies hereditary Hurewicz selection. -/
theorem selection_of_extent (hf : volume S ≠ ∞) (he : IsEmbedding e)
    (h : ∀ D : Set Y, ¬ D.Countable → ∃ x, AccPt x (𝓟 D)) : EventuallyFinite Y :=
  selection_of_countable_inter hf he fun _ hn ↦ countable_inter_of_extent he h hn

/-- Every Lindelöf subspace of the refinement is Hurewicz. -/
theorem lindelof_iff_hurewicz (hf : volume S ≠ ∞) (he : IsEmbedding e) :
    LindelofSpace Y ↔ Hurewicz Y :=
  ⟨fun _ ↦ EventuallyFinite.hurewicz
    (selection_of_extent hf he countableExtent_of_lindelofSpace),
    fun h ↦ h.lindelof⟩

end TopologyByExample.BooleanSierpinski
