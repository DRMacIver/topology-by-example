/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.NormalSurface.Transition
public import Mathlib.Tactic.Linarith
public import Mathlib.Tactic.FieldSimp
public import Mathlib.Tactic.Positivity

/-!
# The lower half-plane and its upper edge

Before adjoining any rays the height is the reciprocal of the distance
from height one. All the future points lie over its upper edge.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.NormalSurface

open Set
open Filter Topology

/-- Height in the original plane. -/
def level (y : ℝ) := 1 / (1 - min y 0)

theorem level_pos (y : ℝ) : 0 < level y := by
  have : 0 < 1 - min y 0 := by linarith [min_le_right y (0 : ℝ)]
  exact one_div_pos.mpr this

theorem level_bound (y : ℝ) : level y ≤ 1 := by
  have h : 1 ≤ 1 - min y 0 := by linarith [min_le_right y (0 : ℝ)]
  exact (one_div_le_one_div_of_le zero_lt_one h).trans_eq (one_div_one)

theorem level_full (t : ℝ) (ht : t ∈ Band) : ∃ y, level y = t := by
  have h : 1 - 1 / t < 0 := sub_neg.mpr (one_lt_one_div ht.1 ht.2)
  refine ⟨1 - 1 / t, ?_⟩
  rw [level, min_eq_left h.le, sub_sub_cancel, one_div_one_div]

theorem level_early {y : ℝ} : level y < 1 ↔ y < 0 := by
  rcases lt_or_ge y 0 with h | h
  · rw [iff_true_intro h, iff_true, level, min_eq_left h.le]
    exact (one_div_lt_one_div_of_lt zero_lt_one (by linarith : (1 : ℝ) < 1 - y)).trans_eq
      one_div_one
  simp [level, min_eq_right h, h.not_gt]

/-- The initial chart. -/
def base : Chart where
  z p := level p.y
  pos _ := level_pos _
  bound _ := level_bound _
  mono _ := by
    intro y z hy
    exact one_div_le_one_div_of_le (by linarith [min_le_right z (0 : ℝ)])
      (sub_le_sub_left (min_le_min_right (0 : ℝ) hy) 1)
  strict _ y z hy hl := by
    have h : y < 0 := level_early.mp hl
    change level y < level z
    rw [level, level, min_eq_left h.le]
    exact one_div_lt_one_div_of_lt (by linarith [min_le_right z (0 : ℝ)])
      (sub_lt_sub_left (lt_min hy h) 1)
  onto _ := level_full

theorem base_mem {p : Point} : p ∈ base.domain ↔ p.y < 0 := level_early

/-- Projection to the closed upper edge and the open strip below. -/
def collapse (p : Point) : ℝ × ℝ := (p.x, base.z p)

theorem edge {p : Point} (hp : 0 ≤ p.y) : collapse p = (p.x, 1) := by
  exact Prod.ext rfl ((base.bound p).antisymm (le_of_not_gt fun h ↦ hp.not_gt (base_mem.mp h)))

end TopologyByExample.NormalSurface
