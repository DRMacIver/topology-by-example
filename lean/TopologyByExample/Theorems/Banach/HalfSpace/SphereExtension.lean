/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Analysis.Normed.Module.Normalize

/-!
# Radially extending a homeomorphism of unit spheres

Any homeomorphism between unit spheres extends to a norm-preserving
homeomorphism between the ambient spaces, by using the same map of
directions on each concentric sphere.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Metric NormedSpace Topology

namespace TopologyByExample.Banach

variable {E F : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
  [NormedAddCommGroup F] [NormedSpace ℝ F]
  (e : sphere (0 : E) 1 ≃ₜ sphere (0 : F) 1)

/-- A nonzero vector defines a point on the unit sphere. -/
def unitDirection (x : E) (hx : x ≠ 0) : sphere (0 : E) 1 :=
  ⟨normalize x, mem_sphere_zero_iff_norm.mpr (norm_normalize hx)⟩

/-- The unit direction varies continuously off the origin. -/
theorem continuous_unitDirection :
    Continuous (fun x : {x : E // x ≠ 0} ↦ unitDirection x.val x.property) :=
  ((continuous_subtypeVal.norm.inv₀ (fun x ↦ (norm_ne_zero_iff.mpr x.property))).smul
    continuous_subtypeVal).subtype_mk _

/-- The image on each ray is determined by the image of its unit vector. -/
def sphereExtension (x : E) : F := by
  classical
  exact if hx : x ≠ 0 then ‖x‖ • (e (unitDirection x hx)).val else 0

/-- Pointwise preservation of norms. -/
@[simp]
theorem norm_sphereExtension (x : E) : ‖sphereExtension e x‖ = ‖x‖ := by
  rw [sphereExtension]
  split
  · rw [norm_smul, Real.norm_of_nonneg (norm_nonneg _),
      mem_sphere_zero_iff_norm.mp (e _).property, mul_one]
  rename_i h
  rw [not_ne_iff.mp h, norm_zero, norm_zero]

/-- On the unit sphere the radial extension is the original map. -/
@[simp]
theorem sphereExtension_apply (x : sphere (0 : E) 1) : sphereExtension e x.val = (e x).val := by
  have hx := ne_of_mem_sphere x.property one_ne_zero
  have hn := mem_sphere_zero_iff_norm.mp x.property
  have hu : unitDirection x.val hx = x := Subtype.ext (normalize_eq_self_of_norm_eq_one hn)
  rw [sphereExtension, dite_eq_left hx, hu, hn, one_smul]

/-- Continuity away from the origin follows by normalization, and at the origin
by the norm formula. -/
theorem continuous_sphereExtension : Continuous (sphereExtension e) := by
  have hc : ContinuousOn (sphereExtension e) {x | x ≠ 0} := by
    apply continuousOn_iff_continuous_domRestrict.mpr
    exact (continuous_subtypeVal.norm.smul (continuous_subtypeVal.comp
      (e.continuous.comp continuous_unitDirection))).congr fun x ↦ by
        change ‖x.val‖ • (e (unitDirection x.val x.property)).val = sphereExtension e x.val
        rw [sphereExtension, dite_eq_left x.property]
  refine continuous_iff_continuousAt.mpr fun x ↦ ?_
  by_cases hx : x ≠ 0
  · exact hc.continuousAt (isOpen_ne.mem_nhds hx)
  rw [not_ne_iff.mp hx, ContinuousAt, show sphereExtension e 0 = 0 by simp [sphereExtension],
    tendsto_zero_iff_norm_tendsto_zero]
  simpa only [norm_sphereExtension, norm_zero] using continuous_norm.tendsto (0 : E)

/-- Inversion commutes with extension along rays. -/
theorem sphereExtension_symm_apply (x : E) : sphereExtension e.symm (sphereExtension e x) = x := by
  by_cases hx : x = 0
  · simp [hx, sphereExtension]
  have hy : sphereExtension e x ≠ 0 :=
    norm_ne_zero_iff.mp (by rwa [norm_sphereExtension, norm_ne_zero_iff])
  have hd : unitDirection (sphereExtension e x) hy = e (unitDirection x hx) := by
    apply Subtype.ext
    change normalize (sphereExtension e x) = _
    rw [sphereExtension, dite_eq_left hx, normalize_smul_of_pos (norm_pos_iff.mpr hx),
      normalize_eq_self_of_norm_eq_one (mem_sphere_zero_iff_norm.mp (e _).property)]
  rw [sphereExtension, dite_eq_left hy, norm_sphereExtension, hd, e.symm_apply_apply]
  exact norm_smul_normalize x

/-- The canonical extension of a homeomorphism of unit spheres. -/
def homeomorphOfSphere : E ≃ₜ F where
  toFun := sphereExtension e
  invFun := sphereExtension e.symm
  left_inv := sphereExtension_symm_apply e
  right_inv := sphereExtension_symm_apply e.symm
  continuous_toFun := continuous_sphereExtension e
  continuous_invFun := continuous_sphereExtension e.symm

/-- The extended homeomorphism preserves norms. -/
@[simp] theorem norm_homeomorphOfSphere (x : E) : ‖homeomorphOfSphere e x‖ = ‖x‖ :=
  norm_sphereExtension e x

end TopologyByExample.Banach
