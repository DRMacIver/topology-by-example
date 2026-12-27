/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PlaneTopology.EntireFamilyBounds
public import TopologyByExample.Theorems.ComplexDynamics.UnicriticalComparison
import Mathlib.Analysis.Calculus.Deriv.Polynomial

/-!
# Entire sections through unicritical bounded orbits

The parameter and initial point may both vary along entire maps. The
resulting locus has no bounded complementary component even if it is
unbounded itself. For polynomial data there is no restriction here on
leading coefficients or degrees.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Function Polynomial TauCeti

namespace TopologyByExample.Unicritical

/-- The locus of parameters for which the prescribed initial point has
bounded orbit under the prescribed unicritical polynomial. -/
def sectionLocus (d : ℕ) (P A : ℂ → ℂ) : Set ℂ :=
  {z | A z ∈ boundedOrbitSet (fun w ↦ w ^ d + P z)}

variable {d : ℕ} {P A : ℂ → ℂ}

/-- The iterates of an entire section are entire. -/
theorem differentiable_section_iterate (d : ℕ) (hp : Differentiable ℂ P)
    (ha : Differentiable ℂ A) (n : ℕ) :
    Differentiable ℂ (fun z ↦ (fun w ↦ w ^ d + P z)^[n] (A z)) := by
  induction n with
  | zero => exact ha
  | succ n ih =>
    simp only [iterate_succ_apply']
    exact (ih.pow _).add hp

/-- The locus is closed for any entire initial section and parameter. -/
theorem isClosed_sectionLocus (hd : 1 < d) (hp : Differentiable ℂ P) (ha : Differentiable ℂ A) :
    IsClosed (sectionLocus d P A) := by
  apply isClosed_of_continuous_majorant
    (fun n ↦ (differentiable_section_iterate d hp ha n).continuous)
    (continuous_const.max hp.continuous.norm : Continuous fun z ↦ max 2 ‖P z‖) (fun _ ↦ Iff.rfl)
  exact fun _ hz ↦ (mem_boundedOrbitSet_iff hd).mp hz

/-- No bounded component of the complement can occur. -/
theorem filledHull_sectionLocus (hd : 1 < d) (hp : Differentiable ℂ P) (ha : Differentiable ℂ A) :
    filledHull (sectionLocus d P A) = sectionLocus d P A := by
  apply filledHull_eq_of_continuous_majorant (differentiable_section_iterate d hp ha)
    (continuous_const.max hp.continuous.norm : Continuous fun z ↦ max 2 ‖P z‖) (fun _ ↦ Iff.rfl)
  exact fun _ hz ↦ (mem_boundedOrbitSet_iff hd).mp hz

/-- This applies to polynomial families even when there is cancellation
of the leading terms, and even to constant data. -/
theorem filledHull_polynomialLocus (hd : 1 < d) (P A : ℂ[X]) :
    filledHull (polynomialLocus d P A) = polynomialLocus d P A :=
  filledHull_sectionLocus hd P.differentiable A.differentiable

/-- Constant parameters recover the usual filled dynamical sets. -/
theorem filledHull_filledSet (hd : 1 < d) (c : ℂ) :
    filledHull (filledSet d c) = filledSet d c :=
  filledHull_sectionLocus hd (differentiable_const c) differentiable_id

/-- Constant sections give the marked parameter sets. -/
theorem filledHull_markedLocus (hd : 1 < d) (z : ℂ) :
    filledHull (markedLocus d z) = markedLocus d z :=
  filledHull_sectionLocus hd differentiable_id (differentiable_const z)

end TopologyByExample.Unicritical
