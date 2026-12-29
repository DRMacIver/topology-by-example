/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SurfaceCirclePath
public import TopologyByExample.Theorems.SurfaceAngularLift
public import Mathlib.Analysis.Complex.Basic
import TopologyByExample.Crosswalk.AssertDecl
import Mathlib.Tactic.Linarith

/-!
# A circle extension linear outside a fixed disc

Use the deformation parameter as a clipped function of the radius.
At every radius at least two the same real linear isometry applies.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function
open scoped unitInterval

namespace TopologyByExample.FixedPointIndex.Surface

private theorem rotation_or_reflection {a : Circle} {g : Circle → Circle}
    (h : (∀ z, g z = a * z) ∨ ∀ z, g z = a * z⁻¹) :
    ∃ A : ℂ ≃L[ℝ] ℂ, ∀ z : Circle, A z = g z := by
  let m : ℂ ≃L[ℝ] ℂ := ContinuousLinearEquiv.smulLeft a
  rcases h with h | h
  · refine ⟨m, fun z ↦ ?_⟩
    rw [h]
    rfl
  · refine ⟨Complex.conjCLE.trans m, fun z ↦ ?_⟩
    rw [h, Circle.coe_mul, Circle.coe_inv_eq_conj]
    rfl

/-- Extend a homeomorphism of the unit circle to the plane without changing
any radius. From radius two on the extension agrees with a single linear map. -/
theorem circle_extension (f : Circle ≃ₜ Circle) :
    ∃ T : ℂ ≃ₜ ℂ, (∀ z, ‖T z‖ = ‖z‖) ∧ (∀ z : Circle, T z = f z) ∧
      ∃ A : ℂ ≃L[ℝ] ℂ, ∀ z, 2 ≤ ‖z‖ → T z = A z := by
  obtain ⟨F, hc, hb, hf, a, ha⟩ := circle_path f
  obtain ⟨A, hA⟩ := rotation_or_reflection ha
  let t (r : ℝ) : I := projIcc 0 1 zero_le_one (r - 1)
  have ht : Continuous t := continuous_projIcc.comp (by fun_prop)
  let G (r : ℝ) := F (t r)
  have hG : Continuous (fun p : ℝ × Circle ↦ G p.1 p.2) :=
    hc.comp ((ht.comp continuous_fst).prodMk continuous_snd)
  have h := homeomorph_radialLift hG (fun r ↦ hb (t r))
  refine ⟨h.homeomorph, norm_radialLift G, fun z ↦ ?_, A, fun z hz ↦ ?_⟩
  · have he : t 1 = 0 := projIcc_eq_zero.mpr (by simp)
    have hs : ray z = z := by simpa only [one_smul] using ray_eq zero_lt_one z
    change radialLift G z = _
    rw [radialLift, Circle.norm_coe, one_smul, hs]
    exact congrArg (fun w : Circle ↦ (w : ℂ)) ((congrArg (fun s ↦ F s z) he).trans (hf _))
  · have he : t ‖z‖ = 1 := projIcc_eq_one.mpr (by linarith)
    change ‖z‖ • (F (t ‖z‖) (ray z) : ℂ) = _
    rw [he, ← hA, ← map_smul, ray_smul]

assert_standard_axioms circle_extension

end TopologyByExample.FixedPointIndex.Surface
