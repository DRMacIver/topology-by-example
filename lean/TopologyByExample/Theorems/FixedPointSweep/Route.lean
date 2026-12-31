/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointSweep.Cylinder
public import TopologyByExample.Theorems.FixedPointSweep.RuleInverse

/-!
# Paths of angular homeomorphisms on spacetime

The joint map preserves the last coordinate. The angular motion
is supported inside the ball of radius one half, is constant near
both time ends and is given by finitely many affine formulas.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology

namespace TopologyByExample.FixedPointIndex.Sweep

/-- A level-preserving homeomorphism with a controlled start and finish. -/
structure Route (m : ℕ) (δ : ℝ) where
  /-- Joint homeomorphism on space and time. -/
  e : E m ≃ₜ E m
  /-- The time label is unchanged. -/
  level : ∀ z, (e z).2 = z.2
  /-- Finitely many affine rules suffice. -/
  rules : Rules univ e
  /-- The motion is confined to the inner half of the cylinder. -/
  outside : ∀ z, 1 / 2 ≤ ‖z.1‖ → e z = z
  /-- The two ends have constant collars. -/
  ends : ∃ a : ℝ, 0 < a ∧
    (∀ x t, t ≤ a → (e (x, t)).1 = (e (x, 0)).1) ∧
    ∀ x t, 1 - a ≤ t → (e (x, t)).1 = (e (x, 1)).1
  /-- At the initial time the motion is small. -/
  start : ∀ x, dist (e (x, 0)).1 x < δ
  /-- At the final time the central region is displaced by a specified amount. -/
  finish : ∀ x, ‖x‖ ≤ 1 / 50 → 1 / 32 < dist (e (x, 1)).1 x

namespace Route

variable {m : ℕ} {δ : ℝ} (R : Route m δ)

theorem symm_level (z : E m) : (R.e.symm z).2 = z.2 :=
  (R.level _).symm.trans (congrArg Prod.snd (R.e.apply_symm_apply z))

theorem apply_eq (x : V m) (t : ℝ) : ((R.e (x, t)).1, t) = R.e (x, t) :=
  Prod.ext rfl (R.level (x,t)).symm

/-- The angular homeomorphism at a single time. -/
def slice (t : ℝ) : V m ≃ₜ V m where
  toFun x := (R.e (x, t)).1
  invFun y := (R.e.symm (y, t)).1
  left_inv x := by
    change (R.e.symm ((R.e (x, t)).1, t)).1 = x
    rw [apply_eq, Homeomorph.symm_apply_apply]
  right_inv y := by
    change (R.e ((R.e.symm (y, t)).1, t)).1 = y
    rw [show ((R.e.symm (y, t)).1, t) = R.e.symm (y, t) from
      Prod.ext rfl (R.symm_level (y,t)).symm, Homeomorph.apply_symm_apply]
  continuous_toFun := by fun_prop
  continuous_invFun := by fun_prop

theorem slice_apply (t : ℝ) (x : V m) : R.slice t x = (R.e (x, t)).1 := rfl

theorem slice_fixed (t : ℝ) {x : V m} (hx : 1 / 2 ≤ ‖x‖) : R.slice t x = x :=
  congrArg Prod.fst (R.outside (x, t) hx)

end Route

end TopologyByExample.FixedPointIndex.Sweep
