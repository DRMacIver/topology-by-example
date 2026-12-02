/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.OmegaSmallSelection
public import TopologyByExample.Theorems.CriticalSelection
public import TopologyByExample.Theorems.OmegaRothberger

/-!
# The bounding and dominating nodes of the selection diagram

The gamma and finite-selection implications identify every bounding-number
and dominating-number critical cardinal in the open-cover diagram. The
minimum is taken over actual subsets of the reals, and its upper witnesses
come from the constructed real copies of extremal Baire-space families.
The pseudointersection and meagre-covering nodes are separate results.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Cardinal Topology

namespace TopologyByExample.SelectionPrinciples

open CardinalCharacteristics

/-- The least size of a real subset failing a specified property. -/
def criticalRealCardinal (P : Set ℝ → Prop) : Cardinal :=
  sInf {κ | ∃ S : Set ℝ, ¬P S ∧ #S = κ}

/-- A lower bound and an actual extremal real witness identify the critical cardinal. -/
theorem criticalRealCardinal_eq {P : Set ℝ → Prop} {κ : Cardinal}
    (hlower : ∀ S : Set ℝ, #S < κ → P S) (hupper : ∃ S : Set ℝ, #S = κ ∧ ¬P S) :
    criticalRealCardinal P = κ := by
  unfold criticalRealCardinal
  obtain ⟨S, hcard, hS⟩ := hupper
  apply le_antisymm
  · exact csInf_le' ⟨S, hS, hcard⟩
  · apply (le_csInf_iff_of_wellFoundedLT
      (s := {μ | ∃ T : Set ℝ, ¬P T ∧ #T = μ}) ⟨_, S, hS, hcard⟩).mpr
    rintro μ ⟨T, hT, rfl⟩
    exact le_of_not_gt fun hlt ↦ hT (hlower T hlt)

/-- Properties containing all small real sets and implying Menger have critical cardinal d. -/
theorem criticalRealCardinal_eq_dominatingNumber {P : Set ℝ → Prop}
    (hlower : ∀ S : Set ℝ, #S < dominatingNumber → P S) (hupper : ∀ S, P S → Menger S) :
    criticalRealCardinal P = dominatingNumber := by
  apply criticalRealCardinal_eq hlower
  obtain ⟨S, hc, hS⟩ := exists_real_not_menger_cardinal_eq
  exact ⟨S, hc, fun h ↦ hS (hupper S h)⟩

/-- Properties containing all small real sets and implying Hurewicz have critical cardinal b. -/
theorem criticalRealCardinal_eq_boundingNumber {P : Set ℝ → Prop}
    (hlower : ∀ S : Set ℝ, #S < boundingNumber → P S) (hupper : ∀ S, P S → Hurewicz S) :
    criticalRealCardinal P = boundingNumber := by
  apply criticalRealCardinal_eq hlower
  obtain ⟨S, hc, hS⟩ := exists_real_not_hurewicz_cardinal_eq
  exact ⟨S, hc, fun h ↦ hS (hupper S h)⟩

/-- The critical cardinal for single gamma-to-gamma selection is b. -/
theorem critical_sOne_gamma_gamma :
    criticalRealCardinal (fun S ↦ SOne (gammaCovers S) (gammaCovers S)) = boundingNumber :=
  criticalRealCardinal_eq_boundingNumber
    (fun _ h ↦ sOne_gamma_gamma_of_cardinal_lt_boundingNumber h)
    (fun _ h ↦ hurewicz_of_sOne_gamma_gamma h)

/-- The critical cardinal for single gamma-to-open selection is d. -/
theorem critical_sOne_gamma_open :
    criticalRealCardinal (fun S ↦ SOne (gammaCovers S) (openCovers S)) = dominatingNumber :=
  criticalRealCardinal_eq_dominatingNumber
    (fun _ h ↦ sOne_gamma_open_of_cardinal_lt_dominatingNumber h)
    (fun _ h ↦ menger_of_sOne_gamma_open h)

/-- The critical cardinal for single gamma-to-omega selection is d. -/
theorem critical_sOne_gamma_omega :
    criticalRealCardinal (fun S ↦ SOne (gammaCovers S) (omegaCovers S)) = dominatingNumber :=
  criticalRealCardinal_eq_dominatingNumber
    (fun _ h ↦ sOne_gamma_omega_of_cardinal_lt_dominatingNumber h)
    (fun _ h ↦ menger_of_sOne_gamma_open (h.mono subset_rfl omegaCovers_subset_openCovers))

/-- The critical cardinal for finite gamma-to-omega selection is d. -/
theorem critical_sFinite_gamma_omega :
    criticalRealCardinal (fun S ↦ SFinite (gammaCovers S) (omegaCovers S)) = dominatingNumber :=
  criticalRealCardinal_eq_dominatingNumber
    (fun _ h ↦ (sOne_gamma_omega_of_cardinal_lt_dominatingNumber h).sFinite)
    (fun _ h ↦ menger_of_sFinite_gamma_omega h)

/-- The critical cardinal for finite omega-to-omega selection is d. -/
theorem critical_sFinite_omega_omega :
    criticalRealCardinal (fun S ↦ SFinite (omegaCovers S) (omegaCovers S)) = dominatingNumber :=
  criticalRealCardinal_eq_dominatingNumber
    (fun _ h ↦ sFinite_omega_omega_of_cardinal_lt_dominatingNumber h)
    (fun _ h ↦ menger_of_sFinite_omega_omega h)

/-- The critical cardinal for finite-union open-to-omega selection is d. -/
theorem critical_uFinite_open_omega :
    criticalRealCardinal (fun S ↦ UFinite (openCovers S) (omegaCovers S)) = dominatingNumber :=
  criticalRealCardinal_eq_dominatingNumber
    (fun _ h ↦ uFinite_open_of_sOne_gamma (sOne_gamma_omega_of_cardinal_lt_dominatingNumber h))
    (fun _ h ↦ menger_of_uFinite_open_omega h)

/-- On Lindelöf spaces, the Gerlits–Nagy property implies Hurewicz selection. -/
theorem GerlitsNagy.hurewicz {X : Type} [TopologicalSpace X] [LindelofSpace X]
    (h : GerlitsNagy X) : Hurewicz X := hurewicz_of_sOne_gamma_gamma h.sOne_gamma_gamma

/-- Hurewicz selection also gives finite-union open-to-omega selection. -/
theorem Hurewicz.uFinite_open_omega {X : Type*} [TopologicalSpace X] (h : Hurewicz X) :
    UFinite (openCovers X) (omegaCovers X) :=
  h.mono subset_rfl gammaCovers_subset_omegaCovers

/-- Rothberger selection restricts to single gamma-to-open selection. -/
theorem Rothberger.sOne_gamma_open {X : Type*} [TopologicalSpace X] (h : Rothberger X) :
    SOne (gammaCovers X) (openCovers X) :=
  h.mono (fun _ h ↦ h.1) subset_rfl

end TopologyByExample.SelectionPrinciples
