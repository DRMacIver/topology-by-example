/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Axioms.CichonDiagram
public import TopologyByExample.Axioms.SetTheoryFoundation
import Mathlib.MeasureTheory.Measure.Lebesgue.Basic

/-!
# Martin's axiom and the covering number of the null ideal

Under `MA(ℵ₁)` the real line is not a union of `ℵ₁` null sets. The poset consists of the compact
sets of positive measure, and a compact set is stronger than the compact sets which contain it.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

open Cardinal Set MeasureTheory
open TopologyByExample.CardinalCharacteristics

namespace TopologyByExample.SetTheory

/-- The compact sets of reals of positive measure. Smaller sets are stronger conditions. -/
private def PositiveCompact : Type := {K : Set ℝ // IsCompact K ∧ volume K ≠ 0}

private instance : Preorder PositiveCompact where
  le K L := L.val ⊆ K.val
  le_refl _ := Subset.rfl
  le_trans _ _ _ h h' := h'.trans h

private theorem exists_compact_disjoint {A N : Set ℝ} (hA : MeasurableSet A) (hA0 : volume A ≠ 0)
    (hN : volume N = 0) : ∃ K : PositiveCompact, K.val ⊆ A ∧ Disjoint K.val N := by
  have h0 : 0 < volume (A \ toMeasurable volume N) := by
    rw [measure_sdiff_null ((measure_toMeasurable N).trans hN)]
    exact pos_iff_ne_zero.mpr hA0
  obtain ⟨K, hK, hKc, hK0⟩ :=
    (MeasurableSet.diff hA (measurableSet_toMeasurable volume N)).exists_lt_isCompact h0
  exact ⟨⟨K, hKc, hK0.ne'⟩, hK.trans sdiff_subset,
    disjoint_left.mpr fun x hx hxN ↦ (hK hx).2 (subset_toMeasurable volume N hxN)⟩

private theorem ccc_positiveCompact : CCC PositiveCompact := by
  intro 𝒜 h𝒜
  have h := Measure.countable_meas_pos_of_disjoint_iUnion₀ (μ := (volume : Measure ℝ))
    (As := fun K : 𝒜 ↦ K.val.val) (fun K ↦ K.val.property.1.measurableSet.nullMeasurableSet)
    fun K L hKL ↦ by
      by_contra h
      obtain ⟨J, hJ, -⟩ := exists_compact_disjoint
        (K.val.property.1.measurableSet.inter L.val.property.1.measurableSet) h
        (measure_empty (μ := volume))
      exact h𝒜 K K.property L L.property (fun h ↦ hKL (Subtype.ext h))
        ⟨J, hJ.trans inter_subset_left, hJ.trans inter_subset_right⟩
  refine Set.countable_coe_iff.mp (Set.countable_univ_iff.mp (h.mono fun K _ ↦ ?_))
  exact pos_iff_ne_zero.mpr K.val.property.2

/-- Under `MA(ℵ₁)`, `cov(𝒩) > ℵ₁`. -/
theorem MartinsAxiomKappa.aleph_one_lt_nullCoveringNumber (h : MartinsAxiomKappa ℵ₁) :
    ℵ₁ < nullCoveringNumber := by
  by_contra! hle
  obtain ⟨ℱ, hℱ, hcov, hc⟩ : nullCoveringNumber ∈
      {κ | ∃ ℱ : Set (Set ℝ), (∀ N ∈ ℱ, volume N = 0) ∧ ⋃₀ ℱ = Set.univ ∧ #ℱ = κ} :=
    csInf_mem ⟨_, range singleton, by rintro _ ⟨x, rfl⟩; exact measure_singleton x,
      eq_univ_of_forall fun x ↦ ⟨{x}, ⟨x, rfl⟩, rfl⟩, rfl⟩
  obtain ⟨K₀, -⟩ := exists_compact_disjoint (A := Set.univ) .univ (by simp)
    (measure_empty (μ := (volume : Measure ℝ)))
  have : Nonempty PositiveCompact := ⟨K₀⟩
  obtain ⟨G, ⟨hne, hdir, -⟩, hG⟩ := h PositiveCompact ccc_positiveCompact
    ((fun N ↦ {K : PositiveCompact | Disjoint K.val N}) '' ℱ) (by
      rintro _ ⟨N, hN, rfl⟩
      refine ⟨fun K L hKL hK ↦ hK.mono_left hKL, fun K ↦ ?_⟩
      obtain ⟨L, hL, hLN⟩ := exists_compact_disjoint K.property.1.measurableSet K.property.2
        (hℱ N hN)
      exact ⟨L, hLN, hL⟩) (mk_image_le.trans (hc.trans_le hle))
  have : Nonempty G := hne.to_subtype
  obtain ⟨x, hx⟩ := IsCompact.nonempty_iInter_of_directed_nonempty_isCompact_isClosed
    (fun K : G ↦ K.val.val)
    (fun K L ↦ let ⟨J, hJ, h1, h2⟩ := hdir K K.property L L.property; ⟨⟨J, hJ⟩, h1, h2⟩)
    (fun K ↦ nonempty_of_measure_ne_zero K.val.property.2) (fun K ↦ K.val.property.1)
    (fun K ↦ K.val.property.1.isClosed)
  obtain ⟨N, hN, hxN⟩ := mem_sUnion.mp (hcov.symm ▸ Set.mem_univ x)
  obtain ⟨K, hK, hKN⟩ := hG _ ⟨N, hN, rfl⟩
  exact disjoint_left.mp hKN (mem_iInter.mp hx ⟨K, hK⟩) hxN

end TopologyByExample.SetTheory
