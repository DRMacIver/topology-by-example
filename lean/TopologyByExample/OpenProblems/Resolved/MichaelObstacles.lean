/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.Selection.Cover.Obstacles
public import TopologyByExample.OpenProblems.Resolved.MichaelSelections

/-!
# Michael's nowhere-zero selection questions over C-spaces

Property C gives affirmative cases of TBE-OP-0800, TBE-OP-1058
and TBE-OP-1380 without a separability hypothesis on the target.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open TopologicalSpace Set Module
open TopologyByExample.Banach TopologyByExample.OpenProblems.Opit1GeneralContinuaAlgCp

namespace TopologyByExample.OpenProblems.Solutions.MichaelSelections

variable {X E : Type} [TopologicalSpace X] [ParacompactSpace X] [T2Space X]
  [NormedAddCommGroup E] [NormedSpace ℝ E] [CompleteSpace E] {φ : X → Set E}

/-- TBE-OP-1380 on C-spaces. -/
theorem op1380_of_propertyC (hc : HasHaverPropertyC X) (hi : IsInfiniteDimRealSpace E)
    (hφ : IsLowerSemicontinuousMulti φ)
    (hh : ∀ x, ∃ (n : ℕ) (L : Fin n → (E →L[ℝ] ℝ)), φ x = {y | ∀ i, L i y = 0}) :
    ∃ f : X → E, Continuous f ∧ ∀ x, f x ∈ φ x ∧ f x ≠ 0 := by
  have hsub (x : X) : ∃ V : Submodule ℝ E, (V : Set E) = φ x := by
    obtain ⟨m, L, he⟩ := hh x
    refine ⟨(ContinuousLinearMap.pi L).ker, ?_⟩
    rw [he]
    ext y
    change (ContinuousLinearMap.pi L) y = 0 ↔ _
    rw [funext_iff]
    rfl
  choose H he using hsub
  have hH : LowerHemicontinuous fun x ↦ (H x : Set E) := by
    rw [funext he]
    exact lowerHemicontinuous_iff_isOpen_inter_nonempty.mpr hφ
  have hprop (x : X) := finite_quotient_of_equations (V := H x) (by rw [he]; exact hh x)
  rw [← funext he]
  exact hc.exists_nonzero_selection_of_finite_codimension
    (infiniteDimensional_iff_outside_finset.mpr hi) hH (fun x ↦ (hprop x).1)
    (fun x ↦ (hprop x).2)

/-- TBE-OP-0800 and TBE-OP-1058 on C-spaces. -/
theorem op0800_of_propertyC (hc : HasHaverPropertyC X) (hi : IsInfiniteDimRealSpace E)
    (hφ : IsLowerSemicontinuousMulti φ)
    (hh : ∀ x, ∃ L : E →L[ℝ] ℝ, L ≠ 0 ∧ φ x = {y | L y = 0}) :
    ∃ f : X → E, Continuous f ∧ ∀ x, f x ∈ φ x ∧ f x ≠ 0 := by
  refine op1380_of_propertyC hc hi hφ fun x ↦ ?_
  obtain ⟨L, _, he⟩ := hh x
  exact ⟨1, fun _ ↦ L, by rw [he]; ext; simp⟩

end TopologyByExample.OpenProblems.Solutions.MichaelSelections
