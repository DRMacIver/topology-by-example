/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PL.Triangulation.Basic
public import TopologyByExample.Theorems.EuclideanCharts
import all TopologyByExample.Theorems.EuclideanCharts
import Mathlib.Analysis.Normed.Lp.PiLp

/-!
# Charts and the empty triangulation

Choosing one chart at each point gives a charted space. In the empty
case one can use the complex with no faces, in any ambient space.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set

namespace TopologyByExample.PL

variable {X : Type*} [TopologicalSpace X]

/-- A collection of local coordinates yields an atlas on the original topology. -/
theorem chartedSpace_of_coordinates {d : ℕ} (h : ∀ x : X, LocalModels.At x (Fin d → ℝ)) :
    Nonempty (ChartedSpace (EuclideanSpace ℝ (Fin d)) X) := by
  let a := (PiLp.continuousLinearEquiv 2 ℝ (fun _ : Fin d ↦ ℝ)).toHomeomorph
  choose e he using fun x ↦ (h x).change a.symm
  exact ⟨⟨range e, e, he, fun x ↦ mem_range_self x⟩⟩

/-- The complex with no faces triangulates the empty space. -/
theorem finitelyTriangulable_empty [IsEmpty X] : FinitelyTriangulable X := by
  let K : PreAbstractSimplicialComplex (Fin 0) := ⊥
  have : IsEmpty (Realization K) := ⟨fun x ↦ by
    obtain ⟨i, -⟩ := x.support_nonempty
    exact Fin.elim0 i⟩
  exact ⟨0, ⟨⟨K, .empty⟩⟩⟩

end TopologyByExample.PL
