/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.TsabanSelection.BorelCardinals

/-!
# Critical cardinalities in the open and Borel selection diagrams

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

namespace TopologyByExample.SelectionPrinciples

open Set TopologicalSpace

open CardinalCharacteristics

/-- The Gerlits–Nagy, Rothberger and finite-power Rothberger critical cardinalities. -/
theorem critical_open_single :
    criticalRealCardinal (fun S ↦ SOne (omegaCovers S) (gammaCovers S)) =
      pseudoIntersectionNumber ∧
    criticalRealCardinal (fun S ↦ SOne (omegaCovers S) (omegaCovers S)) =
      meagreCoveringNumber ∧
    criticalRealCardinal (fun S ↦ SOne (openCovers S) (openCovers S)) =
      meagreCoveringNumber :=
  ⟨critical_gerlitsNagy, critical_sOne_omega_omega, critical_rothberger⟩

/-- All eleven entries for the countable Borel cover classes. -/
theorem critical_borel :
    criticalRealCardinal (fun S ↦ SOne (borelOmegaCovers S) (borelGammaCovers S)) =
      pseudoIntersectionNumber ∧
    criticalRealCardinal (fun S ↦ SOne (borelOmegaCovers S) (borelOmegaCovers S)) =
      meagreCoveringNumber ∧
    criticalRealCardinal (fun S ↦ SOne (borelCovers S) (borelCovers S)) =
      meagreCoveringNumber ∧
    criticalRealCardinal (fun S ↦ SOne (borelGammaCovers S) (borelGammaCovers S)) =
      boundingNumber ∧
    criticalRealCardinal (fun S ↦ UFinite (borelCovers S) (borelGammaCovers S)) =
      boundingNumber ∧
    criticalRealCardinal (fun S ↦ SFinite (borelOmegaCovers S) (borelOmegaCovers S)) =
      dominatingNumber ∧
    criticalRealCardinal (fun S ↦ SOne (borelGammaCovers S) (borelOmegaCovers S)) =
      dominatingNumber ∧
    criticalRealCardinal (fun S ↦ UFinite (borelCovers S) (borelOmegaCovers S)) =
      dominatingNumber ∧
    criticalRealCardinal (fun S ↦ SFinite (borelGammaCovers S) (borelOmegaCovers S)) =
      dominatingNumber ∧
    criticalRealCardinal (fun S ↦ SFinite (borelCovers S) (borelCovers S)) =
      dominatingNumber ∧
    criticalRealCardinal (fun S ↦ SOne (borelGammaCovers S) (borelCovers S)) =
      dominatingNumber :=
  ⟨critical_sOne_borel_omega_gamma, critical_sOne_borel_omega_omega, critical_sOne_borel,
    critical_sOne_borel_gamma_gamma, critical_uFinite_borel_gamma,
    critical_sFinite_borel_omega_omega, critical_sOne_borel_gamma_omega,
    critical_uFinite_borel_omega, critical_sFinite_borel_gamma_omega,
    critical_sFinite_borel, critical_sOne_borel_gamma_ordinary⟩

end TopologyByExample.SelectionPrinciples
