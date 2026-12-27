/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Operators.Sum
public import TopologyByExample.Spaces.CantorSetPerfect
public import TopologyByExample.Spaces.TinyBundle004
public import TopologyByExample.Theorems.LayerBases
public import TopologyByExample.Theorems.SeparationMore
public import TopologyByExample.Theorems.SierpinskiRationals
public import TopologyByExample.Theorems.TinyBundle004

/-!
# Copies of the rationals with different closures

In the real line a copy of the rationals can be dense, or have the Cantor set
as its closure. Neither image is locally closed. Adjoining the real line to
another space gives the same obstruction in a clopen summand.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample.SubspaceExperiment

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- In a locally compact ambient space, no copy of the rationals is locally closed. -/
theorem rationals_not_locallyClosed [LocallyCompactSpace X] {f : ℚ → X} (hf : IsEmbedding f) :
    ¬IsLocallyClosed (range f) := by
  intro h
  have : LocallyCompactSpace ℚ :=
    (Homeomorph.locallyCompactSpace_iff hf.toHomeomorph).mpr h.locallyCompactSpace
  exact Rationals.not_weaklyLocallyCompactSpace inferInstance

/-- Every nonempty perfect separable metrizable space contains a proper dense copy
of the rationals. Choose a countable dense set avoiding one prescribed point and
apply Sierpiński's characterisation. -/
theorem rationalsDense (X : Type*) [TopologicalSpace X] [MetrizableSpace X]
    [SeparableSpace X] [PerfectSpace X] [Nonempty X] :
    ∃ f : ℚ → X, IsEmbedding f ∧ range f ≠ univ ∧ Dense (range f) := by
  obtain ⟨x⟩ := ‹Nonempty X›
  have : SeparableSpace ({x}ᶜ : Set X) :=
    isClosed_singleton.isOpen_compl.isOpenEmbedding_subtypeVal.separableSpace
  obtain ⟨D, hD, hc, hd⟩ := (dense_compl_singleton x).exists_countable_dense_subset
  have : Countable D := hc.to_subtype
  have : Nonempty D := hd.nonempty.to_subtype
  have : PerfectSpace D := LayerBases.perfectSpace_of_dense hd
  obtain ⟨e⟩ := SierpinskiRationals.nonempty_homeomorph_rat (X := D) fun d ↦
    not_isOpen_singleton d
  refine ⟨Subtype.val ∘ e.symm, IsEmbedding.subtypeVal.comp e.symm.isEmbedding, ?_⟩
  rw [range_comp, e.symm.surjective.range_eq, image_univ, Subtype.range_coe]
  exact ⟨fun h ↦ hD (h.symm ▸ mem_univ x) rfl, hd⟩

/-- A nowhere dense, non-locally-closed copy of the rationals in the real line
whose closure is precisely the middle-thirds Cantor set. -/
theorem rationalsNowhereDense :
    ∃ f : ℚ → ℝ, IsEmbedding f ∧ IsNowhereDense (range f) ∧ ¬IsLocallyClosed (range f) ∧
      closure (range f) = cantorSet ∧ IsCompact (closure (range f)) := by
  obtain ⟨f, hf, _, hd⟩ := rationalsDense (ℕ → Bool)
  let g := (Subtype.val : cantorSet → ℝ) ∘ cantorSetHomeomorphNatToBool.symm
  have hg : IsClosedEmbedding g :=
    isClosed_cantorSet.isClosedEmbedding_subtypeVal.comp
      cantorSetHomeomorphNatToBool.symm.isClosedEmbedding
  have he := hg.isEmbedding.comp hf
  have hc : closure (range (g ∘ f)) = cantorSet := by
    rw [range_comp, hg.closure_image_eq, hd.closure_eq, image_univ]
    unfold g
    rw [range_comp, cantorSetHomeomorphNatToBool.symm.surjective.range_eq, image_univ,
      Subtype.range_coe]
  have hn := BernsteinMeagreReservoir.nowhereDense_of_closed_totallyDisconnected
    isClosed_cantorSet BernsteinMeagreReservoir.totallyDisconnected_cantorSet
  exact ⟨_, he, hn.mono (subset_closure.trans hc.le), rationals_not_locallyClosed he,
    hc, hc.symm ▸ isCompact_cantorSet⟩

/-- The standard rational copy in the real summand is not locally closed, and its
closure is a proper noncompact open set. -/
theorem rationalsSummand (X : Type*) [TopologicalSpace X] [Nonempty X] :
    ∃ f : ℚ → X ⊕ ℝ, IsEmbedding f ∧ ¬IsLocallyClosed (range f) ∧
      ¬IsCompact (closure (range f)) ∧ ¬Dense (range f) ∧ ¬IsNowhereDense (range f) := by
  let r : ℚ → ℝ := (↑)
  let i : ℝ → X ⊕ ℝ := Sum.inr
  have hi : IsClosedEmbedding i := IsClosedEmbedding.inr
  have ho : IsOpen (range i) := IsOpenEmbedding.inr.isOpen_range
  have hd : Dense (range r) := Rat.denseRange_cast
  have hc : closure (range (i ∘ r)) = range i := by
    rw [range_comp, hi.closure_image_eq, hd.closure_eq, image_univ]
  refine ⟨i ∘ r, hi.isEmbedding.comp Rat.isEmbedding_coe_real, ?_, ?_, ?_, ?_⟩
  · intro h
    have hp := h.preimage hi.continuous
    rw [range_comp, hi.injective.preimage_image] at hp
    exact rationals_not_locallyClosed Rat.isEmbedding_coe_real hp
  · rw [hc, ← image_univ, ← hi.isEmbedding.isCompact_iff]
    exact noncompact_univ ℝ
  · rw [dense_iff_closure_eq, hc]
    obtain ⟨x⟩ := ‹Nonempty X›
    intro h
    obtain ⟨_, he⟩ : Sum.inl x ∈ range i := h.symm ▸ mem_univ _
    exact Sum.inr_ne_inl he
  · rw [IsNowhereDense, hc, ho.interior_eq]
    exact (range_nonempty i).ne_empty

/-- Adjoining any normal Hausdorff summand to a Dowker space preserves the
Dowker property. In particular one may adjoin the real line. -/
theorem dowkerSum (h : DowkerSpace X) (Y : Type*) [TopologicalSpace Y]
    [NormalSpace Y] [T2Space Y] : DowkerSpace (X ⊕ Y) :=
  ⟨⟨normalSpace_sum_iff.mpr ⟨h.1.1, inferInstance⟩,
    t2Space_sum_iff.mpr ⟨h.1.2, inferInstance⟩⟩, fun hp ↦
      h.2 (countablyParacompactSpace_sum_iff.mp hp).1⟩

end TopologyByExample.SubspaceExperiment
