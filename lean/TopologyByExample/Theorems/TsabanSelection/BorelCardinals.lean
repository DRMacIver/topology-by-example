/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.TsabanSelection.BorelDiagram
public import TopologyByExample.Theorems.TsabanSelection.Centered

/-!
# Critical cardinalities for countable Borel selections on real subspaces

The lower bounds work in all second countable auxiliary topologies. The counterexamples
already fail the corresponding open selection principle.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Cardinal TopologicalSpace

namespace TopologyByExample.SelectionPrinciples

open CardinalCharacteristics

/-- Single Borel ω-to-γ selection has critical cardinal 𝔭. -/
theorem critical_sOne_borel_omega_gamma :
    criticalRealCardinal (fun S ↦ SOne (borelOmegaCovers S) (borelGammaCovers S)) =
      pseudoIntersectionNumber := by
  apply criticalRealCardinal_eq
  · intro S h
    apply (sOne_borel_iff (i := .omega) (j := .gamma)).mpr
    intro s _ _
    exact gerlitsNagy_of_cardinal_lt_pseudoIntersectionNumber h
  · obtain ⟨S, hS, hn⟩ := exists_real_not_gerlitsNagy_cardinal_eq
    exact ⟨S, hS, fun h ↦ hn (SOne.of_borel (i := .omega) (j := .gamma) h)⟩

/-- Single Borel ω-to-ω selection has critical cardinal cov(ℳ). -/
theorem critical_sOne_borel_omega_omega :
    criticalRealCardinal (fun S ↦ SOne (borelOmegaCovers S) (borelOmegaCovers S)) =
      meagreCoveringNumber := by
  apply criticalRealCardinal_eq
  · intro S h
    apply (sOne_borel_iff (i := .omega) (j := .omega)).mpr
    intro s _ _
    exact sOne_omega_omega_of_cardinal_lt_meagreCoveringNumber h
  · obtain ⟨S, hS, hn⟩ := exists_real_not_rothberger_cardinal_eq
    exact ⟨S, hS, fun h ↦ hn (rothberger_of_sOne_omega_omega
      (SOne.of_borel (i := .omega) (j := .omega) h))⟩

/-- Single selection from countable Borel covers has critical cardinal cov(ℳ). -/
theorem critical_sOne_borel :
    criticalRealCardinal (fun S ↦ SOne (borelCovers S) (borelCovers S)) =
      meagreCoveringNumber := by
  apply criticalRealCardinal_eq
  · intro S h
    apply sOne_borel_iff.mpr
    intro s _ _
    exact rothberger_of_cardinal_lt_meagreCoveringNumber h
  · obtain ⟨S, hS, hn⟩ := exists_real_not_rothberger_cardinal_eq
    exact ⟨S, hS, fun h ↦ hn h.of_borel⟩

/-- Single Borel γ-to-γ selection has critical cardinal 𝔟. -/
theorem critical_sOne_borel_gamma_gamma :
    criticalRealCardinal (fun S ↦ SOne (borelGammaCovers S) (borelGammaCovers S)) =
      boundingNumber := by
  apply criticalRealCardinal_eq_boundingNumber
  · intro S h
    apply sOne_borel_iff.mpr
    intro s _ _
    exact sOne_gamma_gamma_of_cardinal_lt_boundingNumber h
  · exact fun _ h ↦ hurewicz_of_sOne_gamma_gamma h.of_borel

/-- The Borel Hurewicz property has critical cardinal 𝔟. -/
theorem critical_uFinite_borel_gamma :
    criticalRealCardinal (fun S ↦ UFinite (borelCovers S) (borelGammaCovers S)) =
      boundingNumber := by
  simpa only [sOne_borel_gamma_gamma_iff] using critical_sOne_borel_gamma_gamma

/-- Finite Borel ω-to-ω selection has critical cardinal 𝔡. -/
theorem critical_sFinite_borel_omega_omega :
    criticalRealCardinal (fun S ↦ SFinite (borelOmegaCovers S) (borelOmegaCovers S)) =
      dominatingNumber :=
  criticalRealCardinal_eq_dominatingNumber
    (fun _ h ↦ sFinite_countable_omega_of_cardinal_lt_dominatingNumber h _)
    (fun _ h ↦ menger_of_sFinite_omega_omega
      (SFinite.of_borel (i := .omega) (j := .omega) h))

/-- Single Borel γ-to-ω selection has critical cardinal 𝔡. -/
theorem critical_sOne_borel_gamma_omega :
    criticalRealCardinal (fun S ↦ SOne (borelGammaCovers S) (borelOmegaCovers S)) =
      dominatingNumber :=
  criticalRealCardinal_eq_dominatingNumber
    (fun _ h ↦ sOne_countable_gamma_omega_of_cardinal_lt_dominatingNumber h _)
    (fun _ h ↦ menger_of_sFinite_gamma_omega
      (SOne.of_borel (i := .gamma) (j := .omega) h).sFinite)

/-- Borel finite-union selection with ω-cover output has critical cardinal 𝔡. -/
theorem critical_uFinite_borel_omega :
    criticalRealCardinal (fun S ↦ UFinite (borelCovers S) (borelOmegaCovers S)) =
      dominatingNumber := by
  simpa only [sOne_borel_gamma_omega_iff] using critical_sOne_borel_gamma_omega

/-- Finite Borel γ-to-ω selection has critical cardinal 𝔡. -/
theorem critical_sFinite_borel_gamma_omega :
    criticalRealCardinal (fun S ↦ SFinite (borelGammaCovers S) (borelOmegaCovers S)) =
      dominatingNumber := by
  simpa only [sFinite_borel_gamma_omega_iff] using critical_uFinite_borel_omega

/-- Finite selection from countable Borel covers has critical cardinal 𝔡. -/
theorem critical_sFinite_borel :
    criticalRealCardinal (fun S ↦ SFinite (borelCovers S) (borelCovers S)) =
      dominatingNumber :=
  criticalRealCardinal_eq_dominatingNumber
    (fun _ h ↦ sFinite_countable_of_cardinal_lt_dominatingNumber h _)
    (fun _ h ↦ h.of_borel)

/-- Single Borel γ-to-ordinary selection has critical cardinal 𝔡. -/
theorem critical_sOne_borel_gamma_ordinary :
    criticalRealCardinal (fun S ↦ SOne (borelGammaCovers S) (borelCovers S)) =
      dominatingNumber := by
  simpa only [sOne_borel_gamma_ordinary_iff] using critical_sFinite_borel

end TopologyByExample.SelectionPrinciples
