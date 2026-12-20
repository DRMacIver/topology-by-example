/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Slices.Dispersion.Sierpinski
public import TopologyByExample.Theorems.PiBases
public import TopologyByExample.Theorems.CompactHausdorffProperties
public import Mathlib.Topology.Baire.Lemmas
import Mathlib.Tactic.TypeStar

/-!
# Bases, category and dimension of the Sierpiński product

The upper level is open and dense. It detects the Baire property, and the product
basis has the same infinite cardinal bound as a basis of the original space.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology TopologicalSpace Cardinal

namespace TopologyByExample.PilotSierpinski

variable {X : Type*} [TopologicalSpace X]

/-- The upper level is open. -/
theorem openEmbedding_true : IsOpenEmbedding (level (X := X) True) := by
  refine ⟨embedding_level _, ?_⟩
  have h : range (level (X := X) True) = Prod.snd ⁻¹' {True} := by
    ext ⟨x, p⟩
    exact ⟨by rintro ⟨y, h⟩; exact congrArg Prod.snd h.symm,
      fun h ↦ ⟨x, Prod.ext rfl (Eq.symm h)⟩⟩
  rw [h]
  exact isOpen_singleton_true.preimage continuous_snd

/-- The upper level is dense. -/
theorem denseRange_true : DenseRange (level (X := X) True) :=
  fun z ↦ closure_mono (singleton_subset_iff.mpr (mem_range_self z.1))
    (top_specializes z.1 z.2).mem_closure

/-- The Baire property is unchanged by the product. -/
theorem baireSpace_iff : BaireSpace (X × Prop) ↔ BaireSpace X := by
  constructor
  · exact fun _ ↦ openEmbedding_true.baireSpace
  intro h
  constructor
  intro U ho hd
  have hc := (embedding_level (X := X) True).continuous
  have D := dense_iInter_of_isOpen_nat (fun n ↦ (ho n).preimage hc)
    (fun n ↦ Dense.preimage (hd n) openEmbedding_true.isOpenMap)
  rw [← preimage_iInter] at D
  exact (denseRange_true.dense_image hc D).mono (image_preimage_subset _ _)

/-- Projection and products of π-bases preserve countable π-weight. -/
theorem countablePiWeight_iff : CountablePiWeight (X × Prop) ↔ CountablePiWeight X :=
  ⟨fun _ ↦ CountablePiWeight.map (f := (Prod.fst : X × Prop → X))
      isOpenMap_fst continuous_fst Prod.fst_surjective,
    fun h ↦ h.prod CountablePiWeight.of_second⟩

/-- Crossing with the two-point space preserves and reflects the weight bound. -/
theorem weightAtMostContinuum_iff :
    WeightAtMostContinuum (X × Prop) ↔ WeightAtMostContinuum X := by
  constructor
  · intro h
    obtain ⟨B, hb, hc⟩ := h.out
    exact ⟨⟨preimage (level True) '' B, (embedding_level True).isInducing.isTopologicalBasis hb,
      mk_image_le.trans hc⟩⟩
  intro h
  obtain ⟨B, hb, hc⟩ := h.out
  let D := countableBasis Prop
  refine ⟨⟨image2 (· ×ˢ ·) B D, hb.prod (isBasis_countableBasis Prop), ?_⟩⟩
  let f (p : B × D) : Set (X × Prop) := p.1.val ×ˢ p.2.val
  have he : image2 (· ×ˢ ·) B D = range f := by
    ext
    constructor
    · rintro ⟨s, hs, t, ht, rfl⟩
      exact ⟨(⟨s, hs⟩, ⟨t, ht⟩), rfl⟩
    · rintro ⟨⟨s, t⟩, rfl⟩
      exact ⟨_, s.property, _, t.property, rfl⟩
  rw [he]
  have hd : #D ≤ 𝔠 :=
    (le_aleph0_iff_set_countable.mpr (countable_countableBasis _)).trans aleph0_lt_continuum.le
  refine mk_range_le.trans ?_
  rw [mk_prod, ← mul_eq_self aleph0_lt_continuum.le]
  exact mul_le_mul' (by simpa only [lift_continuum] using Cardinal.lift_le.mpr hc)
    (by simpa only [lift_continuum] using Cardinal.lift_le.mpr hd)

/-- Separate the two levels before taking the countable-dimensional cover. -/
theorem countableDimensionalSpace_iff :
    CountableDimensionalSpace (X × Prop) ↔ CountableDimensionalSpace X := by
  constructor
  · exact fun h ↦ by_contra fun hn ↦ PolishSpaces.prod_not_countableDimensional_of_left hn h
  intro h
  obtain ⟨e, he⟩ := exists_surjective_nat Prop
  have : CountableDimensionalSpace Prop := by
    refine ⟨fun n ↦ {e n}, eq_univ_of_forall fun p ↦ ?_, fun _ ↦ inferInstance⟩
    obtain ⟨n, rfl⟩ := he p
    exact mem_iUnion.mpr ⟨n, rfl⟩
  exact PolishSpaces.prod_countableDimensional

end TopologyByExample.PilotSierpinski
