/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.TsabanSelection.LargeFinite
public import TopologyByExample.Theorems.TsabanSelection.BorelDiagram

/-!
# Reductions to the Borel diagram

The auxiliary topology characterization transports the remaining reductions from
open selection principles to the countable Borel classes.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set

namespace TopologyByExample.SelectionPrinciples

open CoverKind

variable {X : Type} [TopologicalSpace X]

/-- Finite selections from Borel ω-covers into γ-covers give single selections. -/
theorem sFinite_borel_omega_gamma_iff :
    SFinite (borelOmegaCovers X) (borelGammaCovers X) ↔
      SOne (borelOmegaCovers X) (borelGammaCovers X) := by
  change SFinite (borels (X := X) .omega) (borelGammaCovers X) ↔
    SOne (borels (X := X) .omega) (borelGammaCovers X)
  rw [sFinite_borel_iff (i := .omega) (j := .gamma),
    sOne_borel_iff (i := .omega) (j := .gamma)]
  exact forall_congr' fun s ↦ imp_congr_right fun _ ↦
    imp_congr_right fun _ ↦ @sFinite_omega_gamma_iff X s

/-- Finite Borel γ-to-γ selection collapses to single selection. -/
theorem sFinite_borel_gamma_gamma_iff :
    SFinite (borelGammaCovers X) (borelGammaCovers X) ↔
      SOne (borelGammaCovers X) (borelGammaCovers X) := by
  rw [sFinite_borel_iff, sOne_borel_iff]
  exact forall_congr' fun s ↦ imp_congr_right fun _ ↦
    imp_congr_right fun _ ↦ @sFinite_gamma_gamma_iff X s

/-- Borel ω-to-ordinary single selection is Borel Rothberger selection. -/
theorem sOne_borel_omega_ordinary_iff :
    SOne (borelOmegaCovers X) (borelCovers X) ↔ SOne (borelCovers X) (borelCovers X) := by
  change SOne (borels (X := X) .omega) (borelCovers X) ↔ _
  rw [sOne_borel_iff (i := .omega) (j := .ordinary),
    sOne_borel_iff (i := .ordinary) (j := .ordinary)]
  exact forall_congr' fun s ↦ imp_congr_right fun _ ↦
    imp_congr_right fun _ ↦ @sOne_omega_open_iff X s

/-- Borel γ-to-ordinary finite selection is Borel Menger selection. -/
theorem sFinite_borel_gamma_ordinary_iff :
    SFinite (borelGammaCovers X) (borelCovers X) ↔ SFinite (borelCovers X) (borelCovers X) := by
  rw [sFinite_borel_iff, sFinite_borel_iff (i := .ordinary)]
  exact forall_congr' fun s ↦ imp_congr_right fun _ ↦ imp_congr_right fun _ ↦
    sFinite_gamma_open_iff

/-- Borel ω-to-ordinary finite selection is Borel Menger selection. -/
theorem sFinite_borel_omega_ordinary_iff :
    SFinite (borelOmegaCovers X) (borelCovers X) ↔ SFinite (borelCovers X) (borelCovers X) :=
  ⟨fun h ↦ sFinite_borel_gamma_ordinary_iff.mp
    (h.mono borelGammaCovers_subset_borelOmegaCovers subset_rfl),
    fun h ↦ h.mono borelOmegaCovers_subset_borelCovers subset_rfl⟩

/-- The input to Borel finite-union selection can be restricted to ω- or γ-covers. -/
theorem uFinite_borel_iff_ordinary (i j : CoverKind) :
    UFinite (borels (X := X) i) (borels j) ↔ UFinite (borelCovers X) (borels j) := by
  rw [uFinite_borel_iff, uFinite_borel_iff (i := .ordinary)]
  refine forall_congr' fun s ↦ imp_congr_right fun _ ↦ imp_congr_right fun _ ↦ ?_
  refine uFinite_iff_open ?_ (fun _ h ↦ isOpenCover h)
  cases i with
  | ordinary => exact fun _ h ↦ h.1
  | omega => exact gammaCovers_subset_omegaCovers
  | gamma => exact subset_rfl

/-- Borel finite unions yielding ordinary covers give the Borel Menger property. -/
theorem uFinite_borel_ordinary_iff :
    UFinite (borelCovers X) (borelCovers X) ↔ SFinite (borelCovers X) (borelCovers X) := by
  rw [uFinite_borel_iff, sFinite_borel_iff]
  refine forall_congr' fun s ↦ imp_congr_right fun _ ↦ imp_congr_right fun _ ↦ ?_
  exact uFinite_large_iff (fun _ h ↦ h.1) subset_rfl largeCovers_subset_openCovers subset_rfl

end TopologyByExample.SelectionPrinciples
