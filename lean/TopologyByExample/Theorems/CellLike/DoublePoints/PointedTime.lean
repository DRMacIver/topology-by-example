/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CellLike.Compactum
import Mathlib.Topology.Order.ProjIcc
import Mathlib.Tactic.Linarith

/-!
# Interpolations in the Hilbert cube

Use a time variable going from zero to one and back to zero.
Only during the plateau at one does the interpolation parameter
vary between zero and one.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology TopologicalSpace

namespace TopologyByExample.CellLike

open scoped unitInterval

namespace Pointed

/-- Time on the path out and back. -/
def time (t : I) : I := projIcc 0 1 zero_le_one (min (3 * t.val) (3 - 3 * t.val))

/-- The interpolation parameter. -/
def ratio (t : I) : I := projIcc 0 1 zero_le_one (3 * t.val - 1)

theorem time_cont : Continuous time := by unfold time; fun_prop

theorem ratio_cont : Continuous ratio := by unfold ratio; fun_prop

@[simp] theorem time_zero : time 0 = 0 := by
  exact projIcc_of_le_left _ (min_le_of_left_le (by simp))

@[simp] theorem time_one : time 1 = 0 := by
  exact projIcc_of_le_left _ (min_le_of_right_le (by simp))

@[simp] theorem ratio_zero : ratio 0 = 0 := by
  exact projIcc_of_le_left _ (by simp)

@[simp] theorem ratio_one : ratio 1 = 1 := by
  exact projIcc_of_right_le _ (by norm_num)

theorem split_time (t : I) : ratio t = 0 ∨ ratio t = 1 ∨ time t = 1 := by
  rcases le_or_gt (3 * t.val - 1) 0 with h | h
  · exact Or.inl (projIcc_of_le_left _ h)
  rcases le_or_gt 1 (3 * t.val - 1) with k | k
  · exact Or.inr (Or.inl (projIcc_of_right_le _ k))
  exact Or.inr (Or.inr (projIcc_of_right_le _ (le_min (by linarith) (by linarith))))

/-- Coordinatewise linear interpolation. -/
def line (x y : Cube) (t : I) : Cube := fun i ↦ Icc.convexComb (x i) (y i) t

@[simp] theorem line_zero (x y : Cube) : line x y 0 = x := by ext; simp [line]

@[simp] theorem line_one (x y : Cube) : line x y 1 = y := by ext; simp [line]

@[simp] theorem line_self (x : Cube) (t : I) : line x x t = x := by
  funext i
  exact Icc.convexComb_eq _ _

theorem line_cont {X : Type*} [TopologicalSpace X] {f g : X → Cube} {t : X → I}
    (hf : Continuous f) (hg : Continuous g) (ht : Continuous t) :
    Continuous (fun x ↦ line (f x) (g x) (t x)) :=
  continuous_pi fun i ↦ Icc.continuous_convexComb_prod.comp
    (((continuous_apply i).comp hf).prodMk (((continuous_apply i).comp hg).prodMk ht))

end Pointed

end TopologyByExample.CellLike
