/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.HalfSpace.PointedHalfSpace

/-!
# Identifying the pointed half-space with the ambient space

For a normed space homeomorphic to its sphere the construction by
slope and radius is invertible. The inverse has distance from the
origin bounded by the norm of the input, independently of its direction.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Metric NormedSpace Topology
open scoped NNReal

namespace TopologyByExample.Banach.PointedHalfSpace

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]

/-- Height on the ray of slope x at radius equal to the norm of y. -/
def height (x y : E) : ℝ≥0 := ⟨‖y‖ / (‖x‖ + 1), by positivity⟩

/-- The radius recovers the specified norm. -/
theorem radius_ray_height (x y : E) : radius (ray x (height x y)) = ‖y‖ := by
  rw [radius_ray]
  exact div_mul_cancel₀ _ (by positivity : ‖x‖ + 1 ≠ 0)

omit [NormedSpace ℝ E] in
/-- Nonzero norm ensures positive height. -/
theorem height_ne_zero (x : E) {y : E} (hy : y ≠ 0) : height x y ≠ 0 :=
  NNReal.coe_ne_zero.mp (div_ne_zero (norm_ne_zero_iff.mpr hy) (by positivity : ‖x‖ + 1 ≠ 0))

/-- The parametrization by slope and radial norm is jointly continuous. -/
theorem continuous_ray_height {X : Type*} [TopologicalSpace X] {f g : X → E}
    (hf : Continuous f) (hg : Continuous g) :
    Continuous (fun x ↦ ray (f x) (height (f x) (g x))) := by
  have h : Continuous (fun x ↦ ‖g x‖ / (‖f x‖ + 1)) :=
    hg.norm.div (hf.norm.add continuous_const) (fun x ↦ by positivity)
  exact ((h.smul hf).prodMk (h.subtype_mk _)).subtype_mk _

variable (e : E ≃ₜ sphere (0 : E) 1)

/-- Recover the slope from the unit direction, then choose the height on that ray. -/
def unflatten (y : E) : PointedHalfSpace E := by
  classical
  exact if hy : y ≠ 0 then
    ray (e.symm (unitDirection y hy)) (height (e.symm (unitDirection y hy)) y) else origin

/-- The inverse carries zero to the distinguished point. -/
@[simp] theorem unflatten_zero : unflatten e 0 = origin := by simp [unflatten]

/-- Recover the original vector. -/
theorem flatten_unflatten (y : E) : flatten e (unflatten e y) = y := by
  by_cases hy : y = 0
  · rw [hy, unflatten_zero, flatten_origin]
  rw [unflatten, dite_eq_left hy, flatten, radius_ray_height, slope_ray _ (height_ne_zero _ hy),
    e.apply_symm_apply]
  exact norm_smul_normalize y

/-- The height chosen after flattening is the original height. -/
theorem height_flatten (p : PointedHalfSpace E) : height (slope p) (flatten e p) = p.val.2 := by
  refine NNReal.eq ?_
  change ‖flatten e p‖ / (‖slope p‖ + 1) = (p.val.2 : ℝ)
  rw [norm_flatten, div_eq_iff (by positivity : ‖slope p‖ + 1 ≠ 0), ← radius_ray, ray_slope]

/-- Recover the original point of the half-space. -/
theorem unflatten_flatten (p : PointedHalfSpace E) : unflatten e (flatten e p) = p := by
  by_cases hp : p.val.2 = 0
  · rw [(flatten_eq_zero_iff e _).mpr hp, unflatten_zero]
    exact ((eq_origin_iff _).mpr hp).symm
  have hy := (flatten_eq_zero_iff e p).not.mpr hp
  have hr : 0 < radius p := by rw [← norm_flatten e]; exact norm_pos_iff.mpr hy
  have h : unitDirection (flatten e p) hy = e (slope p) := by
    apply Subtype.ext
    change normalize (radius p • (e (slope p)).val) = _
    rw [normalize_smul_of_pos hr,
      normalize_eq_self_of_norm_eq_one (mem_sphere_zero_iff_norm.mp (e _).property)]
  rw [unflatten, dite_eq_left hy, h, e.symm_apply_apply, height_flatten, ray_slope]

/-- Continuity of the inverse, including at zero. -/
theorem continuous_unflatten : Continuous (unflatten e) := by
  have hc : ContinuousOn (unflatten e) {y | y ≠ 0} := by
    apply continuousOn_iff_continuous_domRestrict.mpr
    apply (continuous_ray_height (e.symm.continuous.comp continuous_unitDirection)
      continuous_subtypeVal).congr
    intro y
    exact (show unflatten e y.val = _ from dite_eq_left y.property).symm
  refine continuous_iff_continuousAt.mpr fun y ↦ ?_
  by_cases hy : y ≠ 0
  · exact hc.continuousAt (isOpen_ne.mem_nhds hy)
  rw [not_ne_iff.mp hy, ContinuousAt, unflatten_zero, tendsto_iff_dist_tendsto_zero]
  exact squeeze_zero (fun _ ↦ dist_nonneg) (fun x ↦ (dist_origin_le (unflatten e x)).trans_eq
    (by rw [← norm_flatten e, flatten_unflatten]))
    (by simpa only [norm_zero] using continuous_norm.tendsto (0 : E))

/-- The upper half-space with a single point of its boundary is homeomorphic to E. -/
def homeomorph : PointedHalfSpace E ≃ₜ E where
  toFun := flatten e
  invFun := unflatten e
  left_inv := unflatten_flatten e
  right_inv := flatten_unflatten e
  continuous_toFun := continuous_flatten e
  continuous_invFun := continuous_unflatten e

end TopologyByExample.Banach.PointedHalfSpace
