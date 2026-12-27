/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Analysis.Normed.Module.Normalize
public import Mathlib.Analysis.InnerProductSpace.PiL2

/-!
# Radial projection for a finite cross-polytope

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

namespace TopologyByExample.CliqueComplex

open NormedSpace

variable {V : Type*} [Fintype V]

/-- The sum norm, in Euclidean coordinates. -/
@[expose] def size (z : EuclideanSpace ℝ V) : ℝ := ∑ i, |z i|

private theorem size_pos {z : EuclideanSpace ℝ V} (hz : z ≠ 0) : 0 < size z := by
  by_contra! hn
  apply hz
  ext i
  have h : |z i| ≤ size z :=
    Finset.single_le_sum (f := fun j ↦ |z j|) (fun j _ ↦ abs_nonneg _) (Finset.mem_univ i)
  exact abs_eq_zero.mp (le_antisymm (h.trans hn) (abs_nonneg _))

private theorem size_smul {r : ℝ} (hr : 0 < r) (z : EuclideanSpace ℝ V) :
    size (r • z) = r * size z := by
  simp [size, abs_mul, abs_of_pos hr, Finset.mul_sum]

/-- Boundary of the cross-polytope on the coordinate axes. -/
abbrev Boundary (V : Type*) [Fintype V] := {z : EuclideanSpace ℝ V // size z = 1}

private theorem ne_zero (z : Boundary V) : z.val ≠ 0 := by
  intro he
  have h := z.property
  simp [he, size] at h

private theorem sphere_ne_zero (z : Metric.sphere (0 : EuclideanSpace ℝ V) 1) :
    z.val ≠ 0 := by
  have h := mem_sphere_zero_iff_norm.mp z.property
  exact norm_ne_zero_iff.mp (by rw [h]; exact one_ne_zero)

/-- Radial projection of the cross-polytope boundary onto the Euclidean unit sphere. -/
def radial (V : Type*) [Fintype V] :
    Boundary V ≃ₜ Metric.sphere (0 : EuclideanSpace ℝ V) 1 where
  toFun z := ⟨normalize z.val, mem_sphere_zero_iff_norm.mpr
    (norm_normalize (ne_zero z))⟩
  invFun z := ⟨(size z.val)⁻¹ • z.val, by
    have h := size_pos (sphere_ne_zero z)
    rw [size_smul (inv_pos.mpr h), inv_mul_cancel₀ h.ne']⟩
  left_inv z := by
    apply Subtype.ext
    change (size (normalize z.val))⁻¹ • normalize z.val = z.val
    have hn : size (normalize z.val) = ‖z.val‖⁻¹ := by
      rw [NormedSpace.normalize, size_smul (inv_pos.mpr (norm_pos_iff.mpr (ne_zero z))),
        z.property, mul_one]
    rw [hn, inv_inv, norm_smul_normalize]
  right_inv z := by
    apply Subtype.ext
    change normalize ((size z.val)⁻¹ • z.val) = z.val
    rw [normalize_smul_of_pos (inv_pos.mpr (size_pos (sphere_ne_zero z))),
      normalize_eq_self_of_norm_eq_one (mem_sphere_zero_iff_norm.mp z.property)]
  continuous_toFun := by
    refine Continuous.subtype_mk ?_ _
    exact (continuous_subtypeVal.norm.inv₀ fun z ↦ norm_ne_zero_iff.mpr
      (ne_zero z)).smul continuous_subtypeVal
  continuous_invFun := by
    have h : Continuous (fun z : Metric.sphere (0 : EuclideanSpace ℝ V) 1 ↦ z.val) :=
      continuous_subtypeVal
    have hs : Continuous (fun z : Metric.sphere (0 : EuclideanSpace ℝ V) 1 ↦ size z.val) :=
      continuous_finsetSum _ fun i _ ↦
        ((PiLp.continuous_apply 2 (fun _ : V ↦ ℝ) i).comp h).abs
    exact ((hs.inv₀ fun z ↦ (size_pos (sphere_ne_zero z)).ne').smul h).subtype_mk _

end TopologyByExample.CliqueComplex
