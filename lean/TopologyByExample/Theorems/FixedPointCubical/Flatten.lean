/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointCubical.Threshold
import Mathlib.Tactic.Module
import Mathlib.Tactic.Ring

/-!
# A global finite affine chart for a wall model

Shear along the increasing diagonal so that the height becomes a signed
coordinate. The chart is just a linear projection on the wall.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.FixedPointIndex.Cubical

open Metric Set Filter Sweep
open scoped Topology

namespace Apex

variable (A : Apex) {x y : Pt} {i : Axis} {b : Bits} {t : ℝ}

variable (c : Pt)

theorem num_continuous (i : Axis) : Continuous (fun x ↦ A.num x i) :=
  continuous_const.mul (continuous_apply _)

/-- The straightening chart of the model at a specified centre. -/
def chart : Pt ≃ₜ Pt where
  toFun x := x - c + (A.height (x - c) - A.num (x - c) 0) • A.rise
  invFun y := y + (A.num y 0 - A.height y) • A.rise + c
  left_inv x := by
    dsimp only
    rw [num_add, height_add]
    module
  right_inv y := by
    dsimp only
    rw [add_sub_cancel_right, num_add, height_add]
    module
  continuous_toFun := ((continuous_id'.sub continuous_const).add
    (((A.continuous.sub (A.num_continuous _)).comp
      (continuous_id'.sub continuous_const)).smul continuous_const))
  continuous_invFun := (continuous_id'.add (((A.num_continuous _).sub
    A.continuous).smul continuous_const)).add continuous_const

theorem chart_rules : Rules univ (A.chart c) := by
  have hr := (Rules.identity (univ : Set Pt)).sub (Rules.const _ c)
  exact hr.plus (((A.rules.after hr).sub ((hr.evaluate 0).mul (A.rise 0))).scale A.rise)

theorem chart_plane (x : Pt) :
    A.mask.wall (dir c x) ↔ A.num (A.chart c x) 0 = 0 := by
  have he : dir c x = dir 0 (x - c) := by
    ext i a
    cases a <;> simp [dir]
  rw [he, A.wall]
  change _ ↔ A.num (x - c + _ • A.rise) 0 = 0
  rw [num_add, add_sub_cancel]

/-- The projection along the positive diagonal. -/
def project (v : Pt) : Pt := v - A.num v 0 • A.rise

theorem num_project (x : Pt) : A.num (A.project x) 0 = 0 := by
  rw [project, sub_eq_add_neg, ← neg_smul, num_add, add_neg_cancel]

theorem num_tangent (x v : Pt) (t : ℝ) :
    A.num (x + t • A.project v) 0 = A.num x 0 := by
  have h := A.num_project v
  unfold num at *
  rw [Pi.add_apply, Pi.smul_apply, smul_eq_mul, mul_add, mul_left_comm (A.rise 0) t,
    h, mul_zero, add_zero]

theorem chart_on {x : Pt} (hx : A.mask.wall (dir c x)) :
    A.chart c x = A.project (x - c) := by
  have ht := (A.chart_plane c x).mp hx
  change A.num (x - c + _ • A.rise) 0 = 0 at ht
  rw [num_add, add_sub_cancel] at ht
  change x - c + (A.height _ - A.num _ _) • A.rise = _
  rw [ht, zero_sub, neg_smul, ← sub_eq_add_neg]
  rfl

theorem chart_track {x v : Pt} {t : ℝ} (hx : A.mask.wall (dir c x))
    (hy : A.mask.wall (dir c (x + t • v))) :
    A.chart c (x + t • v) = A.chart c x + t • A.project v := by
  rw [A.chart_on _ hx, A.chart_on _ hy]
  have he : A.num (x + t • v - c) 0 = A.num (x - c) 0 + t * A.num v 0 := by
    simp only [num, Pi.sub_apply, Pi.add_apply, Pi.smul_apply, smul_eq_mul]
    ring
  unfold project
  rw [he]
  module

end Apex

end TopologyByExample.FixedPointIndex.Cubical
