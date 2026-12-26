/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Analysis.InnerProductSpace.Calculus
public import Mathlib.Analysis.Normed.Module.Normalize
import Mathlib.Geometry.Manifold.SmoothApprox
import TopologyByExample.Theorems.Banach.Selection.Michael

/-!
# Smoothing and homogeneous extension of tangent fields

Normalize a continuous nonvanishing tangent field, extend to the
ambient space and smooth. Orthogonal projection back to the tangent
spaces preserves nonvanishing. Radial extension gives a field as
long as the radius vector and smooth off the origin.

The proof develops Milnor's argument in odd ambient dimension,
following the two-sphere case in `PolishSpacesSphereRP2` written by
Gemini (Google's AI model) under the direction of David R. MacIver.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Metric NormedSpace Topology
open scoped NNReal

namespace TopologyByExample.Banach.HairyBall

variable {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E]

private theorem contDiffAt_normalize {x : E} (hx : x ≠ 0) :
    ContDiffAt ℝ 1 (normalize : E → E) x :=
  ((contDiffAt_id.norm ℝ hx).inv (norm_ne_zero_iff.mpr hx)).smul contDiffAt_id

variable [FiniteDimensional ℝ E]

private theorem smooth_direction (v : sphere (0 : E) 1 → E) (hv : Continuous v)
    (ht : ∀ x, inner ℝ (v x) x.val = 0) (hn : ∀ x, v x ≠ 0) :
    ∃ w : E → E, ContDiff ℝ 1 w ∧ ∀ x ∈ sphere (0 : E) 1,
      inner ℝ (w x) x = 0 ∧ w x ≠ 0 := by
  let u (x : sphere (0 : E) 1) := normalize (v x)
  have hu : Continuous u :=
    (hv.norm.inv₀ fun x ↦ norm_ne_zero_iff.mpr (hn x)).smul hv
  have hF : LowerHemicontinuous (fun _ : E ↦ (univ : Set E)) :=
    lowerHemicontinuous_iff_isOpen_inter_nonempty.mpr fun _ _ ↦ isOpen_const
  obtain ⟨f, hf, _, hfu⟩ := exists_selection_extension hF (fun _ ↦ univ_nonempty)
    (fun _ ↦ convex_univ) (fun _ ↦ isClosed_univ) isClosed_sphere hu (fun _ ↦ mem_univ _)
  obtain ⟨p, hp, he, _⟩ := hf.exists_contDiff_approx 1 continuous_const (fun _ ↦ zero_lt_one)
  refine ⟨fun x ↦ p x - inner ℝ (p x) x • x,
    hp.sub ((hp.inner ℝ contDiff_id).smul contDiff_id), fun x hx ↦ ?_⟩
  have hx' : ‖x‖ = 1 := mem_sphere_zero_iff_norm.mp hx
  constructor
  · rw [inner_sub_left, real_inner_smul_left, real_inner_self_eq_norm_sq, hx']
    ring
  · intro hzero
    let z : sphere (0 : E) 1 := ⟨x, hx⟩
    have hux : inner ℝ (u z) x = 0 := by
      rw [show u z = ‖v z‖⁻¹ • v z from rfl, real_inner_smul_left, ht z, mul_zero]
    have hup : inner ℝ (u z) (p x) = 0 := by
      rw [sub_eq_zero.mp hzero, real_inner_smul_right, hux, mul_zero]
    have hn' : ‖u z‖ = 1 := norm_normalize_eq_one_iff.mpr (hn z)
    have h := abs_real_inner_le_norm (u z) (p x - u z)
    rw [inner_sub_right, hup, real_inner_self_eq_norm_sq, hn', one_pow, zero_sub,
      abs_neg, abs_one, one_mul, ← dist_eq_norm, ← hfu z] at h
    exact (he x).not_ge h

/-- From a continuous nowhere-zero tangent field on the sphere,
construct a field on the ambient space with the same length as the
radius vector, tangent to every sphere and C¹ off the origin. -/
theorem homogeneous_field (v : sphere (0 : E) 1 → E) (hv : Continuous v)
    (ht : ∀ x, inner ℝ (v x) x.val = 0) (hn : ∀ x, v x ≠ 0) :
    ∃ u : E → E, ∀ z ≠ 0, ContDiffAt ℝ 1 u z ∧ inner ℝ (u z) z = 0 ∧ ‖u z‖ = ‖z‖ := by
  obtain ⟨w, hw, hm⟩ := smooth_direction v hv ht hn
  refine ⟨fun z ↦ ‖z‖ • normalize (w (normalize z)), fun z hz ↦ ?_⟩
  obtain ⟨htan, hne⟩ := hm (normalize z)
    (mem_sphere_zero_iff_norm.mpr (norm_normalize_eq_one_iff.mpr hz))
  have hw' : ContDiffAt ℝ 1 (fun y ↦ w (normalize y)) z :=
    hw.contDiffAt.comp z (contDiffAt_normalize hz)
  have hcd : ContDiffAt ℝ 1 (fun y ↦ normalize (w (normalize y))) z :=
    ((hw'.norm ℝ hne).inv (norm_ne_zero_iff.mpr hne)).smul hw'
  refine ⟨(contDiffAt_id.norm ℝ hz).smul hcd, ?_, ?_⟩
  · have h : inner ℝ (w (normalize z)) z = 0 := by
      have he : inner ℝ (w (normalize z)) (‖z‖ • normalize z) = 0 := by
        rw [real_inner_smul_right, htan, mul_zero]
      rwa [norm_smul_normalize] at he
    rw [real_inner_smul_left, NormedSpace.normalize, real_inner_smul_left, h, mul_zero, mul_zero]
  · rw [norm_smul, norm_norm, norm_normalize_eq_one_iff.mpr hne, mul_one]

end TopologyByExample.Banach.HairyBall
