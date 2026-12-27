/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.UnitInterval
import Mathlib.Topology.Order.ProjIcc
import Mathlib.Tactic.Linarith

/-!
# Two traversals of the unit interval

The first traversal finishes halfway and then stays at one.
The second waits at zero for half the time and then traverses
the interval.
This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open scoped unitInterval
open Function

namespace TopologyByExample.CellLike

namespace HalfInterval

/-- Clip a real parameter to the unit interval. -/
def clip : ℝ → I := Set.projIcc 0 1 zero_le_one

@[fun_prop]
theorem continuous_clip : Continuous clip := continuous_projIcc

theorem clip_zero {x : ℝ} (h : x ≤ 0) : clip x = 0 :=
  Set.projIcc_of_le_left _ h

theorem clip_one {x : ℝ} (h : 1 ≤ x) : clip x = 1 :=
  Set.projIcc_of_right_le _ h

theorem clip_val (x : I) : clip x = x := Set.projIcc_val _ _

theorem val_clip {x : ℝ} (h : 0 ≤ x) (k : x ≤ 1) : (clip x : ℝ) = x :=
  congrArg Subtype.val (Set.projIcc_of_mem zero_le_one ⟨h, k⟩)

/-- Time in the first half. -/
def early (x : I) : I := clip (2 * x)

/-- Time in the second half. -/
def late (x : I) : I := clip (2 * x - 1)

@[fun_prop]
theorem continuous_early : Continuous early := by unfold early; fun_prop

@[fun_prop]
theorem continuous_late : Continuous late := by unfold late; fun_prop

theorem early_left {x : I} (h : (x : ℝ) ≤ 1 / 2) : (early x : ℝ) = 2 * x :=
  val_clip (mul_nonneg (by norm_num) x.property.1) (by linarith)

theorem early_right {x : I} (h : 1 / 2 ≤ (x : ℝ)) : early x = 1 :=
  clip_one (by linarith)

theorem late_left {x : I} (h : (x : ℝ) ≤ 1 / 2) : late x = 0 :=
  clip_zero (by linarith)

theorem late_right {x : I} (h : 1 / 2 ≤ (x : ℝ)) : (late x : ℝ) = 2 * x - 1 :=
  val_clip (by linarith) (by linarith [x.property.2])

@[simp] theorem early_zero : early 0 = 0 := clip_zero (by simp)

@[simp] theorem late_zero : late 0 = 0 := late_left (by norm_num)

@[simp] theorem early_one : early 1 = 1 := early_right (by norm_num)

@[simp] theorem late_one : late 1 = 1 := clip_one (by norm_num)

theorem total (x : I) : (early x : ℝ) + late x = 2 * x := by
  rcases le_total (x : ℝ) (1 / 2) with h | h
  · rw [early_left h, late_left h]
    simp
  · rw [early_right h, late_right h]
    change 1 + _ = _
    linarith

theorem strict {x : I} (h : x ≠ 0) (k : x ≠ 1) : (late x : ℝ) < early x := by
  have a : 0 < (x : ℝ) := lt_of_le_of_ne x.property.1 fun e ↦ h (Subtype.ext e.symm)
  have b : (x : ℝ) < 1 := lt_of_le_of_ne x.property.2 fun e ↦ k (Subtype.ext e)
  rcases le_total (x : ℝ) (1 / 2) with hl | hr
  · rw [late_left hl, early_left hl]
    change 0 < _
    linarith
  · rw [late_right hr, early_right hr]
    change _ < 1
    linarith

end HalfInterval

end TopologyByExample.CellLike
