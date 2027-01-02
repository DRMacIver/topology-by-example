/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaBranch.Single
public import TopologyByExample.Theorems.AlphaBranch.Inheritance
public import TopologyByExample.Theorems.AlphaBranch.Grid
public import TopologyByExample.Theorems.UniversalSpaces
import all TopologyByExample.Theorems.PolishSpacesCore
import all TopologyByExample.Theorems.SparseTwin009
import all TopologyByExample.Theorems.AlphaProperties

/-!
# Moving hereditary selection witnesses from the line to branch labels

A hereditarily Hurewicz set of reals is meagre, hence zero-dimensional.
Embed it in Cantor space. Both hereditary Hurewicz and hereditary
γ-selection persist, while failures of selection or boundedness
transfer back across the inverse.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Function Filter Topology TopologicalSpace
open Cardinal hiding univ
open scoped MeasureTheory

namespace TopologyByExample.Alpha.Branch

open Ellentuck PsiPartitions Orthogonal OpenProblems.Solutions.TbeOp0149 CardinalCharacteristics

variable {T : Set Bits}

open SelectionPrinciples

private theorem real_meagre {S : Set ℝ} (h : ∀ D ⊆ S, Hurewicz D) : IsMeagre S := by
  obtain ⟨C, hc, hd⟩ := exists_countable_dense ℝ
  obtain ⟨F, ⟨K, hk, rfl⟩, hs, hf⟩ :=
    (h (S \ C) sdiff_subset).exists_sigmaCompact_between hc.isGδ_compl (fun _ h ↦ h.2)
  have hm : IsMeagre (⋃ i, K i) := by
    refine isMeagre_iUnion fun i ↦ IsNowhereDense.isMeagre
      ((hk i).isClosed.isNowhereDense_iff.mpr ?_)
    refine eq_empty_of_forall_notMem fun x hx ↦ ?_
    obtain ⟨y, hy, hy'⟩ := hd.exists_mem_open isOpen_interior ⟨x, hx⟩
    exact hf (mem_iUnion.mpr ⟨i, interior_subset hy'⟩) hy
  have hn : IsMeagre C := by
    have h' := isMeagre_biUnion hc fun x _ ↦
      (isClosed_singleton.isNowhereDense_iff.mpr (interior_singleton x)).isMeagre
    rwa [biUnion_of_singleton] at h'
  exact (hn.union hm).mono fun _ hx ↦ or_iff_not_imp_left.mpr fun hy ↦ hs ⟨hx, hy⟩

/-- Every hereditarily Hurewicz set of reals has a copy in Cantor
space suitable for use as branch labels. -/
theorem exists_labels {S : Set ℝ} (h : ∀ D ⊆ S, Hurewicz D) :
    ∃ T : Set Bits, Nonempty (S ≃ₜ T) := by
  have : ZeroDimensionalSpace S := PolishSpaces.zeroDimensional_of_embedding_real_dense_compl
    IsEmbedding.subtypeVal (by rw [Subtype.range_coe]; exact dense_of_mem_residual (real_meagre h))
  obtain ⟨g, hg⟩ := UniversalSpaces.exists_isEmbedding_cantorSet (X := S)
  exact ⟨range g, ⟨hg.toHomeomorph⟩⟩

/-- Every continuous image of a hereditarily γ-selecting subspace
still satisfies single γ-to-γ selection on each subset. -/
theorem hereditary_gamma_image {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y] {S : Set X}
    (h : ∀ D ⊆ S, SOne (gammaCovers D) (gammaCovers D)) {g : S → Y} (hg : Continuous g) :
    ∀ D ⊆ range g, SOne (gammaCovers D) (gammaCovers D) := by
  intro D hd
  let V := g ⁻¹' D
  let j (x : V) : X := x.val.val
  have hj : IsEmbedding j := IsEmbedding.subtypeVal.comp IsEmbedding.subtypeVal
  let e := hj.toHomeomorph
  let p (x : V) : D := ⟨g x.val, x.property⟩
  have hc : Continuous p := (hg.comp continuous_subtypeVal).subtype_mk _
  have hp : Surjective p := by
    intro y
    obtain ⟨x, hx⟩ := hd y.property
    exact ⟨⟨x, show g x ∈ D from hx.symm ▸ y.property⟩, Subtype.ext hx⟩
  have hs := h (range j) (range_subset_iff.mpr fun x ↦ x.val.property)
  exact single_image (indexed_of_single hs).of_subtype (hc.comp e.symm.continuous)
    (hp.comp e.symm.surjective)

/-- Hereditary Hurewicz without single γ-selection gives α₂ after
all deletions and continuous relabellings but fails the uniform α₄
test with closed memberships. -/
theorem hereditary_not_uniform_of_real {S : Set ℝ} (h : ∀ D ⊆ S, Hurewicz D)
    (hn : ¬SOne (gammaCovers S) (gammaCovers S)) :
    ∃ T : Set Bits,
      (∀ D ⊆ T, ∀ g : D → Bits, Continuous g → Space .two (branches (range g)).compactum) ∧
      ¬OnFamilies .four (fun U : Set T ↦ IsClosed U) ∧
      Space .two (branches T).compactum ∧ ¬Space .half (branches T).compactum := by
  obtain ⟨T, ⟨e⟩⟩ := exists_labels h
  have hs := hereditary_hurewicz_image h (continuous_subtypeVal.comp e.continuous)
  rw [range_comp, e.surjective.range_eq, image_univ, Subtype.range_coe] at hs
  have hf : ¬OnFamilies .four (fun U : Set T ↦ IsClosed U) :=
    fun h' ↦ hn (single_image (four_closed_iff.mp h') e.symm.continuous e.symm.surjective)
  refine ⟨T, hereditary_hurewicz_iff.mp hs, hf,
    two_of_lambdaPrime (lambdaPrime_of_hereditary_hurewicz hs), fun hh ↦ hf ?_⟩
  intro A ha
  have hm := one_iff_uniform_borel.mp (half_iff_one.mp hh)
  rw [← BorelSpace.measurable_eq (α := T)] at hm
  exact four_iff_one_measurable.mpr hm A fun m ↦ (ha m).measurableSet

/-- Hereditary single γ-selection with an unbounded Borel image
gives the uniform closed α₂ test on all subspaces, but not α₁.₅. -/
theorem uniform_not_half_of_real {S : Set ℝ}
    (h : ∀ D ⊆ S, SOne (gammaCovers D) (gammaCovers D))
    {f : S → ℕ → ℕ} (hf : Measurable[borel S, borel _] f) (hu : IsUnbounded (range f)) :
    ∃ T : Set Bits, (∀ D ⊆ T, OnFamilies .two (fun U : Set D ↦ IsClosed U)) ∧
      Space .two (branches T).compactum ∧ ¬Space .half (branches T).compactum := by
  obtain ⟨T, ⟨e⟩⟩ := exists_labels fun D hd ↦ hurewicz_of_sOne_gamma_gamma (h D hd)
  have hs := hereditary_gamma_image h (continuous_subtypeVal.comp e.continuous)
  rw [range_comp, e.surjective.range_eq, image_univ, Subtype.range_coe] at hs
  have hg := two_image (indexed_of_single (hs T Subset.rfl)).of_subtype continuous_subtypeVal
  rw [Subtype.range_coe] at hg
  refine ⟨T, fun D hd ↦ two_closed_iff_single.mpr (hs D hd), hg, fun hh ↦ hu ?_⟩
  have hm : Measurable[borel T, borel _] (f ∘ e.symm) := by
    rw [← BorelSpace.measurable_eq (α := S)] at hf
    rw [← BorelSpace.measurable_eq (α := T)]
    exact hf.comp e.symm.continuous.measurable
  have hb := one_iff_borel.mp (half_iff_one.mp hh) _ hm
  rwa [range_comp, e.symm.surjective.range_eq, image_univ] at hb

end TopologyByExample.Alpha.Branch
