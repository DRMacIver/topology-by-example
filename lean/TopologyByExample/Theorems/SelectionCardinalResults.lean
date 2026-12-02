/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SplittingNumber
public import TopologyByExample.Theorems.SelectionDiagram
public import TopologyByExample.Theorems.ContinuousSelections
public import TopologyByExample.Theorems.MengerNotHurewicz

/-!
# Cardinal and selection theorem statements

These conjunctions collect the established cardinal bounds, covering
implications, image characterisations and critical cardinals in the form
used by their mathematical exposition.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Cardinal

namespace TopologyByExample.CardinalCharacteristics

/-- The elementary bounds for the three cardinal characteristics. -/
theorem bounding_dominating_splitting_bounds :
    aleph 1 ≤ boundingNumber ∧ boundingNumber ≤ dominatingNumber ∧
      dominatingNumber ≤ continuum ∧ aleph 1 ≤ splittingNumber ∧
      splittingNumber ≤ continuum :=
  ⟨aleph_one_le_boundingNumber, boundingNumber_le_dominatingNumber,
    dominatingNumber_le_continuum, aleph_one_le_splittingNumber,
    splittingNumber_le_continuum⟩

end TopologyByExample.CardinalCharacteristics

namespace TopologyByExample.SelectionPrinciples

open CardinalCharacteristics

/-- Basic implications of the open-cover selection principles on Lindelöf spaces. -/
theorem basic_selection_implications {X : Type} [TopologicalSpace X] [LindelofSpace X] :
    (Rothberger X → Menger X) ∧ (Hurewicz X → Menger X) ∧
      (GerlitsNagy X → Rothberger X ∧ Hurewicz X) ∧
      (SOne (gammaCovers X) (gammaCovers X) → Hurewicz X) ∧
      (SOne (gammaCovers X) (openCovers X) → Menger X) :=
  ⟨Rothberger.menger, Hurewicz.menger, fun h ↦ ⟨h.rothberger, h.hurewicz⟩,
    hurewicz_of_sOne_gamma_gamma, menger_of_sOne_gamma_open⟩

/-- The two continuous-image characterisations on zero-dimensional Lindelöf spaces. -/
theorem continuous_image_characterisations {X : Type} [TopologicalSpace X]
    [ZeroDimensionalSpace X] [LindelofSpace X] :
    (Hurewicz X ↔ ∀ f : X → ℕ → ℕ, Continuous f → IsEventuallyBounded (range f)) ∧
      (Menger X ↔ ∀ f : X → ℕ → ℕ, Continuous f → ¬IsDominating (range f)) :=
  ⟨hurewicz_iff_continuous_images_bounded, menger_iff_continuous_images_not_dominating⟩

/-- The eight open-cover critical cardinals determined by b and d. -/
theorem bounding_dominating_critical_cardinals :
    criticalRealCardinal (fun S ↦ Hurewicz S) = boundingNumber ∧
      criticalRealCardinal (fun S ↦ SOne (gammaCovers S) (gammaCovers S)) = boundingNumber ∧
      criticalRealCardinal (fun S ↦ Menger S) = dominatingNumber ∧
      criticalRealCardinal (fun S ↦ SOne (gammaCovers S) (openCovers S)) = dominatingNumber ∧
      criticalRealCardinal (fun S ↦ SOne (gammaCovers S) (omegaCovers S)) = dominatingNumber ∧
      criticalRealCardinal (fun S ↦ SFinite (gammaCovers S) (omegaCovers S)) = dominatingNumber ∧
      criticalRealCardinal (fun S ↦ SFinite (omegaCovers S) (omegaCovers S)) = dominatingNumber ∧
      criticalRealCardinal (fun S ↦ UFinite (openCovers S) (omegaCovers S)) = dominatingNumber :=
  ⟨nonHurewiczReal_eq_boundingNumber, critical_sOne_gamma_gamma,
    nonMengerReal_eq_dominatingNumber, critical_sOne_gamma_open,
    critical_sOne_gamma_omega, critical_sFinite_gamma_omega,
    critical_sFinite_omega_omega, critical_uFinite_open_omega⟩

/-- Small second-countable spaces satisfy the selection principles below their critical sizes. -/
theorem small_selection_bounds {X : Type} [TopologicalSpace X] [SecondCountableTopology X] :
    (#X < boundingNumber → Hurewicz X ∧ SOne (gammaCovers X) (gammaCovers X)) ∧
      (#X < dominatingNumber → Menger X ∧
        SOne (gammaCovers X) (omegaCovers X) ∧ SFinite (omegaCovers X) (omegaCovers X)) :=
  ⟨fun h ↦ ⟨hurewicz_of_cardinal_lt_boundingNumber h,
      sOne_gamma_gamma_of_cardinal_lt_boundingNumber h⟩,
    fun h ↦ ⟨menger_of_cardinal_lt_dominatingNumber h,
      sOne_gamma_omega_of_cardinal_lt_dominatingNumber h,
      sFinite_omega_omega_of_cardinal_lt_dominatingNumber h⟩⟩

end TopologyByExample.SelectionPrinciples
