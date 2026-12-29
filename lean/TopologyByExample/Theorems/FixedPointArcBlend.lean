/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Analysis.Normed.Module.Basic
public import Mathlib.Topology.UnitInterval
import Mathlib.Tactic.Abel

/-!
# Straight interpolation of the coordinates of an arc

The two endpoint estimates also apply when the interpolation
parameter is a continuous function of the point on the arc.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

open Metric
open scoped unitInterval

namespace TopologyByExample.FixedPointIndex

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]

/-- Linear interpolation for a parameter in the unit interval. -/
@[expose] def arcBlend (t : I) (x y : E) : E := x + (t : ℝ) • (y - x)

@[simp] theorem arcBlend_zero (x y : E) : arcBlend 0 x y = x := by simp [arcBlend]

@[simp] theorem arcBlend_one (x y : E) : arcBlend 1 x y = y := by simp [arcBlend]

@[simp] theorem arcBlend_self (t : I) (x : E) : arcBlend t x x = x := by simp [arcBlend]

@[fun_prop]
theorem continuous_arcBlend {P : Type*} [TopologicalSpace P]
    {f : P → I} {g h : P → E} (hf : Continuous f) (hg : Continuous g) (hh : Continuous h) :
    Continuous fun x ↦ arcBlend (f x) (g x) (h x) := by
  unfold arcBlend
  fun_prop

theorem arcBlend_left (t : I) (x y : E) : dist (arcBlend t x y) x ≤ dist x y := by
  rw [arcBlend, dist_comm x y, dist_eq_norm, add_sub_cancel_left, norm_smul,
    Real.norm_of_nonneg t.property.1, dist_eq_norm]
  exact mul_le_of_le_one_left (norm_nonneg _) t.property.2

theorem arcBlend_right (t : I) (x y : E) : dist (arcBlend t x y) y ≤ dist x y := by
  have he : arcBlend t x y = arcBlend (σ t) y x := by
    change x + (t : ℝ) • (y - x) = y + (1 - (t : ℝ)) • (x - y)
    rw [sub_smul, one_smul, smul_sub, smul_sub]
    abel
  rw [he, dist_comm x y]
  exact arcBlend_left _ _ _

end TopologyByExample.FixedPointIndex
