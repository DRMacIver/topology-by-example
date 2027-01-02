/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.DistributivityCompactum
public import TopologyByExample.Theorems.Transversal.Optimal.DiagramEndpoints
import TopologyByExample.Crosswalk.AssertDecl
import TopologyByExample.Theorems.UniverseProperties.MengerProducts

/-!
# The common values of the cardinal characteristics

When the continuum is ℵ₂ and non(ℳ) = ℵ₁ < cov(ℳ), the inequalities
in Cichoń's diagram determine all ten values. The same hypotheses also
determine the pseudointersection, tower, distributivity, splitting and
reaping numbers.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Cardinal

namespace TopologyByExample.Forcing.RowBounds

open CardinalCharacteristics

/-- The ten values of Cichoń's diagram, five other characteristics, and the continuum. -/
def Diagram : Prop :=
  meagreAdditivityNumber = ℵ₁ ∧ meagreCoveringNumber = ℵ_ 2 ∧
    meagreUniformityNumber = ℵ₁ ∧ meagreCofinalityNumber = ℵ_ 2 ∧
    nullAdditivityNumber = ℵ₁ ∧ nullCoveringNumber = ℵ₁ ∧
    nullUniformityNumber = ℵ_ 2 ∧ nullCofinalityNumber = ℵ_ 2 ∧
    boundingNumber = ℵ₁ ∧ dominatingNumber = ℵ_ 2 ∧
    pseudoIntersectionNumber = ℵ₁ ∧ towerNumber = ℵ₁ ∧
    distributivityNumber = ℵ₁ ∧ splittingNumber = ℵ₁ ∧
    reapingNumber = 𝔠 ∧ (𝔠 : Cardinal.{0}) = ℵ_ 2

/-- The continuum and the two middle values for category determine the whole diagram. -/
theorem diagram (hc : (𝔠 : Cardinal.{0}) = ℵ_ 2) (hu : meagreUniformityNumber = ℵ₁)
    (hv : ℵ₁ < meagreCoveringNumber) : Diagram := by
  have h₂ : (ℵ_ 2 : Cardinal.{0}) = Order.succ ℵ₁ := by rw [succ_aleph, one_add_one_eq_two]
  have hl := h₂.le.trans (Order.succ_le_of_lt hv)
  have small {κ : Cardinal.{0}} (h : ℵ₁ ≤ κ) (h' : κ ≤ meagreUniformityNumber) : κ = ℵ₁ :=
    (h'.trans_eq hu).antisymm h
  have large {κ : Cardinal.{0}} (h : meagreCoveringNumber ≤ κ) (h' : κ ≤ 𝔠) : κ = ℵ_ 2 :=
    (h'.trans_eq hc).antisymm (hl.trans h)
  have ht := towerNumber_le_boundingNumber.trans boundingNumber_le_meagreUniformityNumber
  have ht' := aleph_one_le_pseudoIntersectionNumber.trans pseudoIntersectionNumber_le_towerNumber
  exact ⟨small aleph_one_le_meagreAdditivityNumber meagreAdditivityNumber_le_meagreUniformityNumber,
    large le_rfl meagreCoveringNumber_le_continuum, hu,
    large meagreCoveringNumber_le_meagreCofinalityNumber meagreCofinalityNumber_le_continuum,
    small aleph_one_le_nullAdditivityNumber
      (nullAdditivityNumber_le_nullCoveringNumber.trans
        nullCoveringNumber_le_meagreUniformityNumber),
    small aleph_one_le_nullCoveringNumber nullCoveringNumber_le_meagreUniformityNumber,
    large meagreCoveringNumber_le_nullUniformityNumber nullUniformityNumber_le_continuum,
    large (meagreCoveringNumber_le_nullUniformityNumber.trans
      nullUniformityNumber_le_nullCofinalityNumber) nullCofinalityNumber_le_continuum,
    small aleph_one_le_boundingNumber boundingNumber_le_meagreUniformityNumber,
    large meagreCoveringNumber_le_dominatingNumber dominatingNumber_le_continuum,
    small aleph_one_le_pseudoIntersectionNumber (pseudoIntersectionNumber_le_towerNumber.trans ht),
    small ht' ht,
    small (aleph_one_le_iff.mpr aleph0_lt_distributivityNumber)
      (distributivityNumber_le_splittingNumber.trans splittingNumber_le_meagreUniformityNumber),
    small aleph_one_le_splittingNumber splittingNumber_le_meagreUniformityNumber,
    (large ScaleSets.meagreCoveringNumber_le_reapingNumber
      reapingNumber_le_continuum).trans hc.symm,
    hc⟩

assert_standard_axioms diagram

end TopologyByExample.Forcing.RowBounds
