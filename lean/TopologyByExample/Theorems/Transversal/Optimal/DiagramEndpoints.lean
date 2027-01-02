/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Axioms.CichonDiagram
public import TopologyByExample.Theorems.Transversal.Optimal.DiagramIdeals
import Mathlib.Topology.Baire.Lemmas

/-!
# The endpoints of Cichoń's diagram

Use the same ideals as the covering and uniformity numbers in
`Axioms.CichonDiagram`. Meagre sets in Baire space have meagre Fσ hulls,
and Lebesgue null sets have Borel null hulls. These hulls witness both
upper bounds on cofinality.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set MeasureTheory
open Cardinal hiding univ

namespace TopologyByExample.Forcing.RowBounds

open CardinalCharacteristics

/-- The additivity of the meagre ideal on Baire space. -/
def meagreAdditivityNumber : Cardinal.{0} :=
  idealAdditivity (X := ℕ → ℕ) IsMeagre

/-- The cofinality of the meagre ideal on Baire space. -/
def meagreCofinalityNumber : Cardinal.{0} :=
  idealCofinality (X := ℕ → ℕ) IsMeagre

/-- The additivity of the Lebesgue null ideal on the real line. -/
def nullAdditivityNumber : Cardinal.{0} :=
  idealAdditivity (X := ℝ) fun A ↦ volume A = 0

/-- The cofinality of the Lebesgue null ideal on the real line. -/
def nullCofinalityNumber : Cardinal.{0} :=
  idealCofinality (X := ℝ) fun A ↦ volume A = 0

private theorem meagre_proper : ¬ IsMeagre (univ : Set (ℕ → ℕ)) :=
  not_isMeagre_of_isOpen isOpen_univ univ_nonempty

private theorem meagre_singleton (x : ℕ → ℕ) : IsMeagre {x} :=
  baire_isMeagre_of_countable (countable_singleton x)

/-- Countable unions of meagre sets are meagre. -/
theorem aleph_one_le_meagreAdditivityNumber : ℵ₁ ≤ meagreAdditivityNumber := by
  apply aleph_one_le_idealAdditivity meagre_proper meagre_singleton
  intro F hc hf
  rw [sUnion_eq_biUnion]
  exact isMeagre_biUnion hc hf

/-- The covering number bounds the additivity of the meagre ideal from above. -/
theorem meagreAdditivityNumber_le_meagreCoveringNumber :
    meagreAdditivityNumber ≤ meagreCoveringNumber :=
  idealAdditivity_le_covering meagre_proper meagre_singleton

/-- The uniformity number bounds the additivity of the meagre ideal from above. -/
theorem meagreAdditivityNumber_le_meagreUniformityNumber :
    meagreAdditivityNumber ≤ meagreUniformityNumber :=
  idealAdditivity_le_uniformity meagre_proper meagre_singleton

/-- The covering number bounds the cofinality of the meagre ideal from below. -/
theorem meagreCoveringNumber_le_meagreCofinalityNumber :
    meagreCoveringNumber ≤ meagreCofinalityNumber :=
  covering_le_idealCofinality meagre_singleton

/-- The uniformity number bounds the cofinality of the meagre ideal from below. -/
theorem meagreUniformityNumber_le_meagreCofinalityNumber :
    meagreUniformityNumber ≤ meagreCofinalityNumber :=
  uniformity_le_idealCofinality meagre_proper

/-- Every meagre set lies in a countable union of closed nowhere dense sets. -/
theorem meagreCofinalityNumber_le_continuum : meagreCofinalityNumber ≤ 𝔠 := by
  apply idealCofinality_le_continuum (I := IsMeagre)
  intro A ha
  obtain ⟨S, hs, hc, hsub⟩ := isMeagre_iff_countable_union_isNowhereDense.mp ha
  have : Countable S := hc.to_subtype
  refine ⟨⋃ s : S, closure s.val, ?_, MeasurableSet.iUnion fun _ ↦ isClosed_closure.measurableSet,
    isMeagre_iUnion fun s ↦ (hs _ s.property).closure.isMeagre⟩
  intro x hx
  obtain ⟨s, hS, hxs⟩ := hsub hx
  exact mem_iUnion.mpr ⟨⟨s, hS⟩, subset_closure hxs⟩

private theorem null_proper : volume (univ : Set ℝ) ≠ 0 :=
  Real.volume_univ ▸ ENNReal.top_ne_zero

private theorem null_singleton (x : ℝ) : volume ({x} : Set ℝ) = 0 :=
  measure_singleton x

/-- Countable unions of null sets are null. -/
theorem aleph_one_le_nullAdditivityNumber : ℵ₁ ≤ nullAdditivityNumber := by
  apply aleph_one_le_idealAdditivity (I := fun A : Set ℝ ↦ volume A = 0) null_proper null_singleton
  intro F hc hf
  have : Countable F := hc.to_subtype
  rw [sUnion_eq_iUnion]
  exact measure_iUnion_null fun A ↦ hf _ A.property

/-- The covering number bounds the additivity of the null ideal from above. -/
theorem nullAdditivityNumber_le_nullCoveringNumber :
    nullAdditivityNumber ≤ nullCoveringNumber :=
  idealAdditivity_le_covering (I := fun A : Set ℝ ↦ volume A = 0) null_proper null_singleton

/-- The uniformity number bounds the additivity of the null ideal from above. -/
theorem nullAdditivityNumber_le_nullUniformityNumber :
    nullAdditivityNumber ≤ nullUniformityNumber :=
  idealAdditivity_le_uniformity (I := fun A : Set ℝ ↦ volume A = 0) null_proper null_singleton

/-- The covering number bounds the cofinality of the null ideal from below. -/
theorem nullCoveringNumber_le_nullCofinalityNumber :
    nullCoveringNumber ≤ nullCofinalityNumber :=
  covering_le_idealCofinality (I := fun A : Set ℝ ↦ volume A = 0) null_singleton

/-- The uniformity number bounds the cofinality of the null ideal from below. -/
theorem nullUniformityNumber_le_nullCofinalityNumber :
    nullUniformityNumber ≤ nullCofinalityNumber :=
  uniformity_le_idealCofinality (I := fun A : Set ℝ ↦ volume A = 0) null_proper

/-- Every Lebesgue null set lies inside a Borel null set. -/
theorem nullCofinalityNumber_le_continuum : nullCofinalityNumber ≤ 𝔠 :=
  idealCofinality_le_continuum (I := fun A : Set ℝ ↦ volume A = 0)
    fun _ h ↦ exists_measurable_superset_of_null h

end TopologyByExample.Forcing.RowBounds
