/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Analysis.LocallyConvex.SeparatingDual
import Mathlib.Tactic.FieldSimp

/-!
# Radial normalization of a linear homeomorphism

A real linear homeomorphism gives a homeomorphism preserving norms, by
rescaling the image on every ray. We can prescribe the image of any one
point of the unit sphere. This allows characteristic disks in different
norms to be matched together with a chosen vertex.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Metric Topology

namespace TopologyByExample.RadialHomeomorph

variable {E F : Type*} [NormedAddCommGroup E] [NormedAddCommGroup F]
  [NormedSpace ℝ E] [NormedSpace ℝ F] (e : E ≃L[ℝ] F)

/-- Rescale each image vector to have the norm of the original. -/
def radial (x : E) : F := (‖x‖ / ‖e x‖) • e x

theorem norm_radial (x : E) : ‖radial e x‖ = ‖x‖ := by
  by_cases h : x = 0
  · simp [radial, h]
  have hn := norm_ne_zero_iff.mpr (mt e.map_eq_zero_iff.mp h)
  rw [radial, norm_smul, norm_div, norm_norm, norm_norm, div_mul_cancel₀ _ hn]

theorem continuous_radial : Continuous (radial e) := by
  refine continuous_iff_continuousAt.mpr fun x ↦ ?_
  by_cases h : x = 0
  · subst x
    rw [ContinuousAt, show radial e 0 = 0 by simp [radial], tendsto_zero_iff_norm_tendsto_zero]
    simp only [norm_radial]
    simpa only [norm_zero] using continuous_norm.tendsto (0 : E)
  have hn := norm_ne_zero_iff.mpr (mt e.map_eq_zero_iff.mp h)
  exact (continuous_norm.continuousAt.div e.continuous.norm.continuousAt hn).smul
    e.continuous.continuousAt

theorem radial_symm (x : E) : radial e.symm (radial e x) = x := by
  by_cases h : x = 0
  · simp [radial, h]
  have hx := norm_ne_zero_iff.mpr h
  have hn := norm_ne_zero_iff.mpr (mt e.map_eq_zero_iff.mp h)
  rw [radial, norm_radial, radial, map_smul, e.symm_apply_apply, norm_smul, norm_div,
    norm_norm, norm_norm, smul_smul]
  convert one_smul ℝ x using 2
  field_simp

/-- Radial normalization as a homeomorphism. -/
def ofLinear : E ≃ₜ F :=
  ⟨⟨radial e, radial e.symm, radial_symm e, radial_symm e.symm⟩,
    continuous_radial e, continuous_radial e.symm⟩

include e in
/-- A norm-preserving homeomorphism carrying a specified unit vector
to another in a linearly homeomorphic space. -/
theorem exists_marked (x : sphere (0 : E) 1) (y : sphere (0 : F) 1) :
    ∃ f : E ≃ₜ F, (∀ z, ‖f z‖ = ‖z‖) ∧ f x.val = y.val := by
  have hx := mem_sphere_zero_iff_norm.mp x.property
  have hy := mem_sphere_zero_iff_norm.mp y.property
  have hn := norm_ne_zero_iff.mp (hx.trans_ne one_ne_zero)
  obtain ⟨g, hg⟩ := SeparatingDual.exists_continuousLinearEquiv_apply_eq (R := ℝ)
    (mt e.map_eq_zero_iff.mp hn) (norm_ne_zero_iff.mp (hy.trans_ne one_ne_zero))
  refine ⟨ofLinear (e.trans g), norm_radial _, ?_⟩
  change (‖x.val‖ / ‖g (e x.val)‖) • g (e x.val) = y.val
  rw [hg, hx, hy, div_one, one_smul]

end TopologyByExample.RadialHomeomorph
