/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.HalfSpace.SphereExtension
public import Mathlib.Topology.Instances.NNReal.Lemmas

/-!
# A half-space retaining just one boundary point

When E is homeomorphic to its unit sphere the open upper half-space
together with the origin is homeomorphic to E. The radial parameter
is the sum of the height and the horizontal norm. The direction comes
from applying the sphere homeomorphism to the horizontal coordinate
divided by the height.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Metric NormedSpace Topology
open scoped NNReal

namespace TopologyByExample.Banach

/-- The open upper half-space together with the origin. -/
abbrev PointedHalfSpace (E : Type*) [Zero E] := {p : E × ℝ≥0 // p.2 = 0 → p.1 = 0}

namespace PointedHalfSpace

variable {E : Type*} [NormedAddCommGroup E]

/-- The distinguished point at height zero. -/
def origin : PointedHalfSpace E := ⟨(0, 0), fun _ ↦ rfl⟩

/-- A point has height zero if and only if it is the distinguished point. -/
theorem eq_origin_iff (p : PointedHalfSpace E) : p = origin ↔ p.val.2 = 0 :=
  ⟨fun h ↦ by rw [h]; rfl, fun h ↦ Subtype.ext (Prod.ext (p.property h) h)⟩

/-- Radial parameter given by the sum of the norm and height. -/
def radius (p : PointedHalfSpace E) : ℝ := ‖p.val.1‖ + (p.val.2 : ℝ)

/-- The sum of the norm and height is continuous. -/
theorem continuous_radius : Continuous (radius (E := E)) :=
  continuous_subtypeVal.fst.norm.add (NNReal.continuous_coe.comp continuous_subtypeVal.snd)

/-- Nonnegativity of the radial parameter. -/
theorem radius_nonneg (p : PointedHalfSpace E) : 0 ≤ radius p :=
  add_nonneg (norm_nonneg _) p.val.2.coe_nonneg

/-- The radial parameter controls the distance from the origin. -/
theorem dist_origin_le (p : PointedHalfSpace E) : dist p origin ≤ radius p := by
  change max (dist p.val.1 0) (dist (p.val.2 : ℝ) 0) ≤ _
  rw [dist_zero_right, dist_zero_right, Real.norm_of_nonneg p.val.2.coe_nonneg]
  exact max_le (le_add_of_nonneg_right p.val.2.coe_nonneg) (le_add_of_nonneg_left (norm_nonneg _))

variable [NormedSpace ℝ E]

/-- Given a slope and height, recover the point on the corresponding ray. -/
def ray (x : E) (s : ℝ≥0) : PointedHalfSpace E :=
  ⟨((s : ℝ) • x, s), fun h ↦ by change s = 0 at h; simp [h]⟩

/-- Radius along a given ray. -/
theorem radius_ray (x : E) (s : ℝ≥0) : radius (ray x s) = (s : ℝ) * (‖x‖ + 1) := by
  change ‖(s : ℝ) • x‖ + (s : ℝ) = _
  rw [norm_smul, Real.norm_of_nonneg s.coe_nonneg, mul_add, mul_one]

/-- The slope at a point, with value zero at the origin. -/
def slope (p : PointedHalfSpace E) : E := (p.val.2 : ℝ)⁻¹ • p.val.1

/-- Slope and height recover the point, even at the origin. -/
theorem ray_slope (p : PointedHalfSpace E) : ray (slope p) p.val.2 = p := by
  refine Subtype.ext (Prod.ext ?_ rfl)
  change (p.val.2 : ℝ) • (p.val.2 : ℝ)⁻¹ • p.val.1 = p.val.1
  by_cases h : p.val.2 = 0
  · rw [p.property h, smul_zero, smul_zero]
  exact smul_inv_smul₀ (NNReal.coe_ne_zero.mpr h) _

/-- Slope on a positive-height ray. -/
theorem slope_ray (x : E) {s : ℝ≥0} (hs : s ≠ 0) : slope (ray x s) = x :=
  inv_smul_smul₀ (NNReal.coe_ne_zero.mpr hs) _

variable (e : E ≃ₜ sphere (0 : E) 1)

/-- Change a slope into a unit direction and use the radial parameter for the length. -/
def flatten (p : PointedHalfSpace E) : E := radius p • (e (slope p)).val

/-- The flattening map reads the radius as a norm. -/
@[simp] theorem norm_flatten (p : PointedHalfSpace E) : ‖flatten e p‖ = radius p := by
  rw [flatten, norm_smul, Real.norm_of_nonneg (radius_nonneg _),
    mem_sphere_zero_iff_norm.mp (e _).property, mul_one]

/-- The distinguished point maps to zero. -/
@[simp] theorem flatten_origin : flatten e origin = 0 := by
  simp [flatten, radius, origin]

/-- The distinguished point is the only point mapping to zero. -/
theorem flatten_eq_zero_iff (p : PointedHalfSpace E) : flatten e p = 0 ↔ p.val.2 = 0 := by
  rw [← eq_origin_iff]
  refine ⟨fun h ↦ dist_le_zero.mp ((dist_origin_le p).trans_eq ?_),
    fun h ↦ h ▸ flatten_origin e⟩
  rw [← norm_flatten e, h, norm_zero]

/-- The flattening map is continuous even at the origin. -/
theorem continuous_flatten : Continuous (flatten e) := by
  refine continuous_iff_continuousAt.mpr fun p ↦ ?_
  by_cases hp : p.val.2 = 0
  · rw [ContinuousAt, (flatten_eq_zero_iff e p).mpr hp, tendsto_zero_iff_norm_tendsto_zero]
    exact (continuous_radius.tendsto p).congr (fun x ↦ (norm_flatten e x).symm) |>.trans
      (by rw [← norm_flatten e, (flatten_eq_zero_iff e p).mpr hp, norm_zero])
  have hc : ContinuousAt slope p :=
    ((NNReal.continuous_coe.comp continuous_subtypeVal.snd).continuousAt.inv₀
      (NNReal.coe_ne_zero.mpr hp)).smul continuous_subtypeVal.fst.continuousAt
  exact continuous_radius.continuousAt.smul
    (continuous_subtypeVal.continuousAt.comp (e.continuous.continuousAt.comp hc))

end PointedHalfSpace

end TopologyByExample.Banach
