/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.TsabanSelection.BorelTails

/-!
# Implications in the Scheepers diagram for countable Borel covers

The open-cover arrows apply in every auxiliary topology. Tail intersections give the
reverse arrows from finite selections to single selections for Borel γ-covers.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set TopologicalSpace

namespace TopologyByExample.SelectionPrinciples

variable {X : Type} [t : TopologicalSpace X]

/-- Every countable Borel γ-cover is a countable Borel ω-cover. -/
theorem borelGammaCovers_subset_borelOmegaCovers : borelGammaCovers X ⊆ borelOmegaCovers X :=
  fun _ h ↦ ⟨h.1.isOmegaCover, h.2⟩

/-- The ordinary Borel covers include the ω-covers. -/
theorem borelOmegaCovers_subset_borelCovers : borelOmegaCovers X ⊆ borelCovers X :=
  fun _ h ↦ ⟨h.1.toIsCover, h.2⟩

/-- Single γ-to-γ selection is equivalent to the Borel Hurewicz property. -/
theorem sOne_borel_gamma_gamma_iff :
    SOne (borelGammaCovers X) (borelGammaCovers X) ↔
      UFinite (borelCovers X) (borelGammaCovers X) := by
  refine ⟨fun h ↦ uFinite_borel_iff.mpr ?_, sOne_borel_gamma_gamma_of_uFinite⟩
  intro s hsc hs
  exact hurewicz_of_sOne_gamma_gamma ((sOne_borel_iff (t := t)).mp h s hsc hs)

/-- For countable Borel covers, finite γ-to-ω selection is equivalent to finite
unions from ordinary covers forming an ω-cover. -/
theorem sFinite_borel_gamma_omega_iff :
    SFinite (borelGammaCovers X) (borelOmegaCovers X) ↔
      UFinite (borelCovers X) (borelOmegaCovers X) := by
  refine ⟨fun h ↦ (uFinite_borel_iff (i := .ordinary) (j := .omega)).mpr ?_,
    fun h ↦ (sOne_borel_gamma_omega_of_uFinite h).sFinite⟩
  intro s hsc hs
  exact uFinite_open_omega_of_sFinite_gamma_omega
    ((sFinite_borel_iff (t := t) (i := .gamma) (j := .omega)).mp h s hsc hs)

/-- Even a single choice per Borel γ-cover suffices under the finite-union principle. -/
theorem sOne_borel_gamma_omega_iff :
    SOne (borelGammaCovers X) (borelOmegaCovers X) ↔
      UFinite (borelCovers X) (borelOmegaCovers X) :=
  ⟨fun h ↦ sFinite_borel_gamma_omega_iff.mp h.sFinite, sOne_borel_gamma_omega_of_uFinite⟩

/-- Borel Hurewicz selection implies finite γ-to-ω selection. -/
theorem sFinite_borel_gamma_omega_of_hurewicz
    (h : UFinite (borelCovers X) (borelGammaCovers X)) :
    SFinite (borelGammaCovers X) (borelOmegaCovers X) :=
  sFinite_borel_gamma_omega_iff.mpr (h.mono subset_rfl borelGammaCovers_subset_borelOmegaCovers)

/-- Single γ-to-ordinary selection is equivalent to the Borel Menger property. -/
theorem sOne_borel_gamma_ordinary_iff :
    SOne (borelGammaCovers X) (borelCovers X) ↔ SFinite (borelCovers X) (borelCovers X) := by
  refine ⟨fun h ↦ sFinite_borel_iff.mpr ?_, sOne_borel_gamma_of_sFinite_borel⟩
  intro s hsc hs
  exact menger_of_sOne_gamma_open ((sOne_borel_iff (t := t)).mp h s hsc hs)

/-- Single Borel ω-to-ω selection implies single Borel ordinary selection. -/
theorem sOne_borel_of_sOne_borel_omega
    (h : SOne (borelOmegaCovers X) (borelOmegaCovers X)) :
    SOne (borelCovers X) (borelCovers X) := by
  apply sOne_borel_iff.mpr
  intro s hsc hs
  exact rothberger_of_sOne_omega_omega
    ((sOne_borel_iff (t := t) (i := .omega) (j := .omega)).mp h s hsc hs)

/-- Finite Borel ω-to-ω selection implies single γ-to-ω selection. -/
theorem sOne_borel_gamma_omega_of_sFinite_omega
    (h : SFinite (borelOmegaCovers X) (borelOmegaCovers X)) :
    SOne (borelGammaCovers X) (borelOmegaCovers X) :=
  sOne_borel_gamma_omega_iff.mpr (sFinite_borel_gamma_omega_iff.mp
    (h.mono borelGammaCovers_subset_borelOmegaCovers subset_rfl))

/-- All the generating implications of the Borel Scheepers diagram. -/
theorem borel_scheepers_diagram :
    (SOne (borelOmegaCovers X) (borelGammaCovers X) →
      SOne (borelGammaCovers X) (borelGammaCovers X) ∧
      SOne (borelOmegaCovers X) (borelOmegaCovers X)) ∧
    (SOne (borelGammaCovers X) (borelGammaCovers X) →
      SOne (borelGammaCovers X) (borelOmegaCovers X)) ∧
    (SOne (borelOmegaCovers X) (borelOmegaCovers X) →
      SOne (borelCovers X) (borelCovers X) ∧ SFinite (borelOmegaCovers X) (borelOmegaCovers X)) ∧
    (SFinite (borelOmegaCovers X) (borelOmegaCovers X) →
      SOne (borelGammaCovers X) (borelOmegaCovers X)) ∧
    (SOne (borelGammaCovers X) (borelOmegaCovers X) → SFinite (borelCovers X) (borelCovers X)) ∧
    (SOne (borelCovers X) (borelCovers X) → SFinite (borelCovers X) (borelCovers X)) :=
  ⟨fun h ↦ ⟨h.mono borelGammaCovers_subset_borelOmegaCovers subset_rfl,
      h.mono subset_rfl borelGammaCovers_subset_borelOmegaCovers⟩,
    fun h ↦ h.mono subset_rfl borelGammaCovers_subset_borelOmegaCovers,
    fun h ↦ ⟨sOne_borel_of_sOne_borel_omega h, h.sFinite⟩,
    sOne_borel_gamma_omega_of_sFinite_omega,
    fun h ↦ sOne_borel_gamma_ordinary_iff.mp
      (h.mono subset_rfl borelOmegaCovers_subset_borelCovers),
    SOne.sFinite⟩

end TopologyByExample.SelectionPrinciples
