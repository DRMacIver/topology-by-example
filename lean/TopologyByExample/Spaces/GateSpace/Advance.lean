/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.GateSpace.Segment
import Mathlib.Analysis.Convex.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity

/-!
# Radial motion within a region admitting one common label

The first fifth of the time interval raises the upper half of the
space to the trunk and creates room elsewhere for a specified label.
After changing the labels, raise every point to the trunk and move
along it to radius one.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace
open scoped unitInterval

namespace TopologyByExample.GateSpace.Room

open Gate Motion

/-- Linear progress on the indicated fifth of the time interval. -/
def step (n : ℕ) (t : I) : I :=
  ⟨min 1 (max 0 (5 * t - n)), le_min zero_le_one (le_max_left _ _), min_le_left _ _⟩

theorem continuous_step (n : ℕ) : Continuous (step n) :=
  (continuous_const.min (continuous_const.max
    ((continuous_const.mul continuous_subtypeVal).sub continuous_const))).subtype_mk _

theorem step_zero (n : ℕ) : step n 0 = 0 := by
  apply Subtype.ext
  simp [step]

theorem step_one (n : ℕ) (h : n ≤ 4) : step n 1 = 1 := by
  have h' : (n : ℝ) ≤ 4 := by exact_mod_cast h
  apply Subtype.ext
  exact min_eq_left (le_max_of_le_right (by rw [Icc.coe_one]; linarith))

theorem step_prev {n : ℕ} {t : I} (h : 0 < (step (n + 1) t : ℝ)) :
    (step n t : ℝ) = 1 := by
  have h' := (lt_max_iff.mp (lt_min_iff.mp h).2).resolve_left (lt_irrefl _)
  exact min_eq_left (le_max_of_le_right (by push_cast at h'; linarith))

theorem step_next {n : ℕ} {t : I} (h : (step n t : ℝ) ≠ 1) :
    (step (n + 1) t : ℝ) = 0 :=
  le_antisymm (le_of_not_gt (mt step_prev h)) (step _ _).property.1

variable {B : Type} [TopologicalSpace B] {π : C(B, Parameters)} (k : ℕ) (x : Raw π) (t : I)

/-- Height throughout the contraction. -/
def level : ℝ := min 1 ((1 + step 0 t) * x.h + step 3 t)

theorem raised : x.h ≤ level x t := by
  apply le_min x.ht.2
  have := mul_nonneg (step 0 t).property.1 x.ht.1
  linarith [(step 3 t).property.1]

theorem level_mem : level x t ∈ Icc 0 1 :=
  ⟨x.ht.1.trans (raised _ _), min_le_left _ _⟩

theorem at_trunk (hf : 0 < (step 4 t : ℝ)) : level x t = 1 := by
  rw [level, step_prev (n := 3) hf]
  exact min_eq_left (le_add_of_nonneg_left
    (mul_nonneg (add_nonneg zero_le_one (step 0 t).property.1) x.ht.1))

/-- Radius small enough for k. -/
def limit : ℝ := min x.r (1 / (1 + (k : ℝ) + (π x.b k : ℝ)))

theorem limit_mem : limit k x ∈ Icc 0 x.r := ⟨le_min x.rad.1 (by positivity), min_le_left _ _⟩

/-- The parameter-dependent change of radius vanishes at the trunk. -/
def amount : I :=
  ⟨step 0 t * min 1 (2 - 2 * x.h),
    mul_nonneg (step 0 t).property.1 (le_min zero_le_one (by linarith [x.ht.2])),
    (mul_le_of_le_one_right (step 0 t).property.1 (min_le_left _ _)).trans (step 0 t).property.2⟩

/-- Radius during insertion of the common label. -/
def reduced : ℝ := mix x.r (limit k x) (amount x t)

/-- Radius throughout the contraction. -/
def advance : ℝ := mix (reduced k x t) 1 (step 4 t)

theorem reduced_mem : reduced k x t ∈ Icc (limit k x) x.r :=
  convex_Icc _ _ (right_mem_Icc.mpr (limit_mem k x).2) (left_mem_Icc.mpr (limit_mem k x).2)
    (sub_nonneg.mpr (amount x t).property.2) (amount x t).property.1 (sub_add_cancel _ _)

theorem advance_mem : advance k x t ∈ Icc 0 1 :=
  mix_mem ⟨(limit_mem k x).1.trans (reduced_mem k x t).1, (reduced_mem k x t).2.trans x.rad.2⟩
    (right_mem_Icc.mpr zero_le_one) _

theorem advance_pos (hr : 0 < x.r) : 0 < advance k x t := by
  have h : 0 < limit k x := lt_min hr (by positivity)
  have h' := h.trans_le (reduced_mem k x t).1
  have h₁ := (reduced_mem k x t).2.trans x.rad.2
  exact (show advance k x t ∈ Icc (reduced k x t) 1 from
    convex_Icc _ _ (left_mem_Icc.mpr h₁) (right_mem_Icc.mpr h₁)
      (sub_nonneg.mpr (step 4 t).property.2) (step 4 t).property.1 (sub_add_cancel _ _)).1
    |>.trans_lt' h'

theorem advance_reduced (hq : level x t < 1) : advance k x t = reduced k x t := by
  have h : step 4 t = 0 :=
    Subtype.ext (le_antisymm (le_of_not_gt fun hf ↦ hq.ne (at_trunk x t hf))
      (step 4 t).property.1)
  rw [advance, h, mix_zero]

theorem advance_le (hq : level x t < 1) : advance k x t ≤ x.r :=
  (advance_reduced k x t hq).trans_le (reduced_mem k x t).2

theorem advance_limit (hq : level x t < 1) (hc : 0 < (step 1 t : ℝ)) :
    advance k x t = limit k x := by
  have ha := step_prev (n := 0) hc
  have hh : 2 * x.h < 1 := by
    rw [level, ha, min_lt_iff] at hq
    linarith [hq.resolve_left (lt_irrefl _), (step 3 t).property.1]
  have he : amount x t = 1 := by
    apply Subtype.ext
    simp only [amount, ha, min_eq_left (by linarith : 1 ≤ 2 - 2 * x.h), one_mul, Icc.coe_one]
  rw [advance_reduced k x t hq, reduced, he, mix_one]

end TopologyByExample.GateSpace.Room
