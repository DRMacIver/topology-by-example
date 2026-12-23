/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.HoustonAndNadlerContinua
import TopologyByExample.Theorems.SineCurveLocalSeparating

/-!
# Solution wrapper for `TBE-OP-4446` and `TBE-OP-4205` (Pyrih 2000)

The proofs about local separating points of subcontinua of the closed topologist's sine curve live
in `TopologyByExample.Theorems.SineCurveLocalSeparating`.

This file was written by Antigravity (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set
open TopologyByExample.SineCurves
open TopologyByExample.SineCurveLocalSeparating
open TopologyByExample.OpenProblems
open TopologyByExample.OpenProblems.HoustonAndNadlerContinua

namespace TopologyByExample.OpenProblems.Solutions.PyrihSineCurveLocalSeparating

private abbrev X : Type := ClosedTopologistsSineCurve

private theorem isMetricContinuum_X : IsMetricContinuum X := by
  have hnt : Nontrivial X :=
    ⟨ClosedTopologistsSineCurve.origin, ClosedTopologistsSineCurve.one, fun h ↦ by
      have := congrArg (fun p : X ↦ (p : ℝ × ℝ).1) h
      norm_num [ClosedTopologistsSineCurve.origin, ClosedTopologistsSineCurve.one] at this⟩
  exact ⟨⟨hnt, inferInstance, inferInstance, inferInstance⟩, inferInstance⟩

/-- Resolution of `TBE-OP-4205` (Pyrih 2000): the closed topologist's sine curve refutes
Tymchatyn's Problem 68. -/
theorem not_tymchatynConnectedLocalSeparatingPointsArcwiseConnected :
    ¬ TymchatynConnectedLocalSeparatingPointsArcwiseConnected := by
  intro h
  have harc := h X isMetricContinuum_X localSeparatingPoints_isConnected univ isConnected_univ
  exact not_arcConnectedSpace_univ harc

/-- Resolution of `TBE-OP-4446` (Pyrih 2000): the closed topologist's sine curve refutes
Tymchatyn's Problem 67. -/
theorem not_tymchatynLocalSeparatingPointsNotCountableClosedUnion :
    ¬ TymchatynLocalSeparatingPointsNotCountableClosedUnion := by
  intro h
  have harc := h X isMetricContinuum_X localSeparatingPoints_not_countable_closed_union
    univ isConnected_univ
  exact not_arcConnectedSpace_univ harc

end TopologyByExample.OpenProblems.Solutions.PyrihSineCurveLocalSeparating
