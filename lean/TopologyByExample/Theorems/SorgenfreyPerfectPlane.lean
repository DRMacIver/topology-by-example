/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SorgenfreyPerfectProducts
public import TopologyByExample.Theorems.PerfectMetacompact

/-!
# Closed G-delta sets in the Sorgenfrey plane

The plane is the two-coordinate case of Heath–Michael's finite-power theorem.
The closed-set characterization also gives countable metacompactness.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Topology
open scoped TopologyByExample.SorgenfreyLine

namespace TopologyByExample.SorgenfreyLine

/-- Every closed subset of the Sorgenfrey plane is G-delta. -/
theorem isGδ_of_isClosed_prod {F : Set (ℝₗ × ℝₗ)} (hF : IsClosed F) : IsGδ F := by
  let e : (Fin 2 → ℝₗ) ≃ₜ (ℝₗ × ℝₗ) := Homeomorph.finTwoArrow
  have h := (SorgenfreyPower.isGδ_closed_fin 2 (e ⁻¹' F)
    (hF.preimage e.continuous)).preimage e.symm.continuous
  convert h using 1
  ext x
  simp

/-- The Sorgenfrey plane is countably metacompact. -/
theorem countablyMetacompactSpace_prod : CountablyMetacompactSpace (ℝₗ × ℝₗ) :=
  countablyMetacompactSpace_of_closed_gdelta fun _ h ↦ isGδ_of_isClosed_prod h

end TopologyByExample.SorgenfreyLine
