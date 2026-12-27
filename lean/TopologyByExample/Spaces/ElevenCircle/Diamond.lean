/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Analysis.Normed.Module.Normalize
public import Mathlib.Analysis.Complex.Circle

/-!
# Radial projection of the diamond onto the unit circle

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

namespace TopologyByExample.FinitePoset.ElevenCircle

open NormedSpace

/-- The sum norm on the real and imaginary parts. -/
@[expose] def size (z : ℂ) : ℝ := |z.re| + |z.im|

private theorem size_pos {z : ℂ} (hz : z ≠ 0) : 0 < size z := by
  by_contra! hn
  apply hz
  unfold size at hn
  apply Complex.ext <;> simp only [Complex.zero_re, Complex.zero_im]
  · exact abs_eq_zero.mp (le_antisymm (by linarith [abs_nonneg z.im]) (abs_nonneg _))
  · exact abs_eq_zero.mp (le_antisymm (by linarith [abs_nonneg z.re]) (abs_nonneg _))

private theorem size_smul {r : ℝ} (hr : 0 < r) (z : ℂ) : size (r • z) = r * size z := by
  simp [size, abs_mul, abs_of_pos hr, mul_add]

/-- Boundary of the planar diamond. -/
abbrev Diamond := {z : ℂ // size z = 1}

private theorem ne_zero (z : Diamond) : z.val ≠ 0 := by
  intro he
  have h := z.property
  simp [he, size] at h

/-- Radial change of norm between the planar diamond and the unit circle. -/
def radial : Diamond ≃ₜ Circle where
  toFun z := ⟨NormedSpace.normalize z.val, mem_sphere_zero_iff_norm.mpr
    (norm_normalize (ne_zero z))⟩
  invFun z := ⟨(size z)⁻¹ • (z : ℂ), by
    have h := size_pos (Circle.coe_ne_zero z)
    rw [size_smul (inv_pos.mpr h), inv_mul_cancel₀ h.ne']⟩
  left_inv z := by
    apply Subtype.ext
    change (size (NormedSpace.normalize z.val))⁻¹ • NormedSpace.normalize z.val = z.val
    have hn : size (NormedSpace.normalize z.val) = ‖z.val‖⁻¹ := by
      rw [NormedSpace.normalize, size_smul (inv_pos.mpr (norm_pos_iff.mpr (ne_zero z))),
        z.property, mul_one]
    rw [hn, inv_inv, norm_smul_normalize]
  right_inv z := by
    apply Circle.ext
    change NormedSpace.normalize ((size z)⁻¹ • (z : ℂ)) = (z : ℂ)
    rw [normalize_smul_of_pos (inv_pos.mpr (size_pos (Circle.coe_ne_zero z))),
      normalize_eq_self_of_norm_eq_one (Circle.norm_coe z)]
  continuous_toFun := by
    refine Continuous.subtype_mk ?_ _
    exact (continuous_subtypeVal.norm.inv₀ fun z ↦ norm_ne_zero_iff.mpr
      (ne_zero z)).smul continuous_subtypeVal
  continuous_invFun := by
    have h : Continuous (fun z : Circle ↦ (z : ℂ)) := continuous_subtypeVal
    have hs : Continuous (fun z : Circle ↦ size z) :=
      (Complex.continuous_re.comp h).abs.add (Complex.continuous_im.comp h).abs
    exact ((hs.inv₀ fun z ↦ (size_pos (Circle.coe_ne_zero z)).ne').smul h).subtype_mk _

end TopologyByExample.FinitePoset.ElevenCircle
