/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointSweep.Coordinates
import Mathlib.Tactic.Linarith

/-!
# Extension coordinates outside the working cube

Use a ray from the origin to write each point as a scale times
a point of the working cube. Outside the cube the point lies on
its boundary. The interpolation parameter returns to one half
before the radius reaches one half.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology

namespace TopologyByExample.FixedPointIndex.Sweep

variable {m : ℕ} {x : V m}

/-- Radial scale of the working cube, never smaller than one. -/
def scale (x : V m) : ℝ := max 1 (4 * ‖x‖)

theorem scale_ge (x : V m) : 1 ≤ scale x := le_max_left _ _
theorem scale_pos (x : V m) : 0 < scale x := zero_lt_one.trans_le (scale_ge x)

theorem scale_eq (hx : x ∈ cube m) : scale x = 1 := by
  change ‖x‖ ≤ 1 / 4 at hx
  exact max_eq_left (by linarith)

@[fun_prop] theorem continuous_scale : Continuous (scale (m := m)) := by
  unfold scale
  fun_prop

/-- Projection to the working cube, fixed on that cube. -/
def project (x : V m) : cube m := by
  refine ⟨(scale x)⁻¹ • x, ?_⟩
  change ‖_‖ ≤ (1 / 4 : ℝ)
  rw [norm_smul, Real.norm_eq_abs, abs_of_pos (inv_pos.mpr (scale_pos x)),
    inv_mul_le_iff₀ (scale_pos x)]
  linarith [show 4 * ‖x‖ ≤ scale x from le_max_right _ _]

theorem project_scale (x : V m) : scale x • (project x).val = x :=
  smul_inv_smul₀ (scale_pos x).ne' x

theorem project_of_mem (hx : x ∈ cube m) : (project x).val = x := by
  have h := project_scale x
  rwa [scale_eq hx, one_smul] at h

theorem project_out (hx : x ∉ cube m) : ‖(project x).val‖ = 1 / 4 := by
  change ¬‖x‖ ≤ 1 / 4 at hx
  have h : scale x = 4 * ‖x‖ := max_eq_right (by linarith)
  change ‖(scale x)⁻¹ • x‖ = _
  rw [norm_smul, Real.norm_eq_abs, abs_of_pos (inv_pos.mpr (scale_pos x)),
    ← div_eq_inv_mul, div_eq_iff (scale_pos x).ne']
  linarith

@[fun_prop] theorem continuous_project : Continuous (project (m := m)) :=
  ((continuous_scale.inv₀ (fun x ↦ (scale_pos x).ne')).smul continuous_id).subtype_mk _

end TopologyByExample.FixedPointIndex.Sweep
