/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.TsabanSelection.RowPowers
public import TopologyByExample.Theorems.TsabanSelection.RowEscape
public import Mathlib.MeasureTheory.Constructions.BorelSpace.Basic

/-!
# No σ-compact hull inside an Fσδ superset

A real set with Hurewicz finite powers may lie in an Fσδ set without any intermediate
σ-compact set. The construction uses finite-row patterns with well-founded labels and
needs no comparison hypothesis on 𝔟 and 𝔡. This addresses Update 1 in §2 of Tsaban's
selection principles survey.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Topology
open scoped MeasureTheory

namespace TopologyByExample.ScaleSets

open CardinalCharacteristics SelectionPrinciples

namespace Rows

/-- Every piece has finite rows, as do the finite-support points. -/
theorem family_subset_finiteRows (f : BoundingIndex → ℕ → ℕ) :
    family f ⊆ finiteRows := by
  rintro x (hx | hx)
  · exact fun _ ↦ hx.subset fun _ h ↦ h.2
  · obtain ⟨a, ha⟩ := mem_iUnion.mp hx
    exact piece_subset_finiteRows _ _ ha

/-- The finite-row space contains no σ-compact hull of the family. -/
theorem no_sigmaCompact_hull {f : BoundingIndex → ℕ → ℕ} (hf : ∀ a, StrictMono (f a)) :
    ¬∃ F : Set (ℕ → Bool), IsSigmaCompact F ∧ family f ⊆ F ∧ F ⊆ finiteRows := by
  rintro ⟨F, ⟨K, hc, he⟩, hs, ht⟩
  obtain ⟨a, x, hx, hn⟩ := exists_missed_point hc
    (fun i ↦ (subset_iUnion K i).trans (he.le.trans ht)) hf
  exact hn (he.ge (hs (Or.inr (mem_iUnion.mpr ⟨a, hx⟩))))

/-- The real copy of the finite-row space is an Fσδ set. -/
theorem finiteRows_image_eq :
    ∃ C : ℕ → ℕ → Set ℝ, (∀ i n, IsCompact (C i n)) ∧
      cantorReal '' finiteRows = ⋂ i, ⋃ n, C i n := by
  obtain ⟨C, hc, he⟩ := finiteRows_eq
  refine ⟨fun i n ↦ cantorReal '' C i n, fun i n ↦ (hc i n).image
    isEmbedding_cantorReal.continuous, ?_⟩
  rw [he]
  simp only [← image_iUnion]
  exact isEmbedding_cantorReal.injective.injOn.image_iInter_eq

end Rows

/-- A Hurewicz real set with Hurewicz finite powers and an Fσδ superset with no
intermediate σ-compact set. -/
theorem exists_real_hurewicz_no_sigmaCompact_between :
    ∃ H B : Set ℝ, Hurewicz H ∧ (∀ n : ℕ, Hurewicz (Fin n → H)) ∧ H ⊆ B ∧
      (∃ C : ℕ → ℕ → Set ℝ, (∀ i n, IsCompact (C i n)) ∧ B = ⋂ i, ⋃ n, C i n) ∧
      MeasurableSet[borel ℝ] B ∧ ¬∃ F : Set ℝ, IsSigmaCompact F ∧ H ⊆ F ∧ F ⊆ B := by
  obtain ⟨f, hf, hi, hu⟩ := exists_bounding_scale
  let H := cantorReal '' Rows.family f
  let B := cantorReal '' Rows.finiteRows
  let e : Rows.family f ≃ₜ H := isEmbedding_cantorReal.homeomorphImage _
  let : ZeroDimensionalSpace (Rows.family f) :=
    zeroDimensionalSpace_of_isInducing IsEmbedding.subtypeVal.isInducing
  let : ZeroDimensionalSpace H := zeroDimensionalSpace_of_isInducing e.symm.isInducing
  refine ⟨H, B, hurewicz_of_continuous_surjective e e.continuous e.surjective
    (Rows.hurewicz_family hf hi hu), ?_, image_mono (Rows.family_subset_finiteRows f),
    Rows.finiteRows_image_eq, ?_, ?_⟩
  · intro n
    let p := Homeomorph.piCongrRight (fun _ : Fin n ↦ e)
    exact hurewicz_of_continuous_surjective p p.continuous p.surjective
      (Rows.hurewicz_powers hf hi hu)
  · obtain ⟨C, hc, he⟩ := Rows.finiteRows_image_eq
    rw [← BorelSpace.measurable_eq (α := ℝ), show B = _ from he]
    exact MeasurableSet.iInter fun i ↦ MeasurableSet.iUnion fun n ↦
      (hc i n).isClosed.measurableSet
  · rintro ⟨F, hF, hHF, hFB⟩
    apply Rows.no_sigmaCompact_hull hf
    have hpre : IsSigmaCompact (cantorReal ⁻¹' F) := by
      rw [isEmbedding_cantorReal.isSigmaCompact_iff, image_preimage_eq_of_subset
        (hFB.trans (image_subset_range _ _))]
      exact hF
    exact ⟨_, hpre, fun _ h ↦ hHF (mem_image_of_mem cantorReal h), fun x h ↦ by
      obtain ⟨y, hy, he⟩ := hFB h
      exact isEmbedding_cantorReal.injective he ▸ hy⟩

end TopologyByExample.ScaleSets
