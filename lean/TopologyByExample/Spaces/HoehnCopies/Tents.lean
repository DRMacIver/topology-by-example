/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.HoehnCopies.Ramp
import Mathlib.Topology.Algebra.Monoid
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-!
# Depth of an arm during the synchronized traversal

The depth in a block is a triangular function of time. At each fixed
time it is affine and nondecreasing in the arm number.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology

namespace TopologyByExample.HoehnCopies

open Hoehn

/-- One unit triangular pulse, supported on the time interval for block `i`. -/
def tent (i : ℕ) (t : ℝ) := max 0 (1 - |t - (entry i + 1)|)

/-- The coefficient of the arm number in the depth coordinate. -/
def width (n : ℕ) (t : ℝ) := ∑ i ∈ Finset.range (blocks n), tent i t

/-- Depth of the zeroth arm. -/
def base (n : ℕ) (t : ℝ) :=
  (lead n : ℝ) * max 0 (1 - t) + (lead n : ℝ) * max 0 (t - entry (blocks n)) +
    ∑ i ∈ Finset.range (blocks n), (depth n 0 i : ℝ) * tent i t

/-- Depth of the arm at the indicated time. -/
def level (n : ℕ) (d : Arm) (t : ℝ) := base n t + d.val * width n t

variable {n i j : ℕ} {t : ℝ}

theorem tent_cont (i : ℕ) : Continuous (tent i) := by unfold tent; fun_prop

theorem tent_before (h : t ≤ entry i) : tent i t = 0 := by
  exact max_eq_left (by linarith [neg_le_abs (t - (entry i + 1))])

theorem tent_after (h : entry (i + 1) ≤ t) : tent i t = 0 := by
  rw [entry_succ] at h
  exact max_eq_left (by linarith [le_abs_self (t - (entry i + 1))])

theorem tent_nonneg (i : ℕ) (t : ℝ) : 0 ≤ tent i t := le_max_left _ _

theorem tent_le (i : ℕ) (t : ℝ) : tent i t ≤ 1 :=
  max_le zero_le_one (sub_le_self _ (abs_nonneg _))

theorem width_cont (n : ℕ) : Continuous (width n) :=
  continuous_finsetSum _ fun _ _ ↦ tent_cont _

theorem base_cont (n : ℕ) : Continuous (base n) := by
  unfold base
  apply Continuous.add (by fun_prop)
  exact continuous_finsetSum _ fun _ _ ↦ continuous_const.mul (tent_cont _)

theorem width_nonneg (n : ℕ) (t : ℝ) : 0 ≤ width n t :=
  Finset.sum_nonneg fun _ _ ↦ tent_nonneg _ _

theorem width_after (h : entry (blocks n) ≤ t) : width n t = 0 :=
  Finset.sum_eq_zero fun _ hi ↦
    tent_after ((entry_mono (Nat.succ_le_of_lt (Finset.mem_range.mp hi))).trans h)

private theorem level_idle (d : Arm) (h : ∀ i < blocks n, tent i t = 0) :
    level n d t = (lead n : ℝ) * max 0 (1 - t) + (lead n : ℝ) * max 0 (t - entry (blocks n)) := by
  have hw : width n t = 0 := Finset.sum_eq_zero fun i hi ↦ h i (Finset.mem_range.mp hi)
  unfold level base
  rw [hw, mul_zero, add_zero, Finset.sum_eq_zero, add_zero]
  exact fun i hi ↦ by rw [h i (Finset.mem_range.mp hi), mul_zero]

theorem level_first (n : ℕ) (d : Arm) (h : t ≤ 1) :
    level n d t = (lead n : ℝ) * (1 - t) := by
  rw [level_idle _ (fun i _ ↦ tent_before (h.trans (entry_pos i))),
    max_eq_left (sub_nonpos.mpr (h.trans (entry_pos _))), max_eq_right (sub_nonneg.mpr h),
    mul_zero, add_zero]

theorem level_final (d : Arm) (h : entry (blocks n) ≤ t) :
    level n d t = (lead n : ℝ) * (t - entry (blocks n)) := by
  rw [level_idle _ (fun _ hi ↦ tent_after ((entry_mono (Nat.succ_le_of_lt hi)).trans h)),
    max_eq_left (sub_nonpos.mpr ((entry_pos _).trans h)), max_eq_right (sub_nonneg.mpr h),
    mul_zero, zero_add]

theorem level_block (d : Arm) (hi : i < blocks n) (h : t ∈ Icc (entry i) (entry (i + 1))) :
    level n d t = (depth n d i : ℝ) * tent i t := by
  have hh (j : ℕ) (hji : j ≠ i) : tent j t = 0 := by
    rcases lt_or_gt_of_ne hji with h' | h'
    · exact tent_after ((entry_mono (Nat.succ_le_of_lt h')).trans h.1)
    exact tent_before (h.2.trans (entry_mono (Nat.succ_le_of_lt h')))
  have hw : width n t = tent i t :=
    Finset.sum_eq_single_of_mem i (Finset.mem_range.mpr hi) fun j _ hj ↦ hh j hj
  have hl := (entry_pos i).trans h.1
  have hr := h.2.trans (entry_mono (Nat.succ_le_of_lt hi))
  unfold level base
  rw [hw, max_eq_left (sub_nonpos.mpr hl), max_eq_left (sub_nonpos.mpr hr), mul_zero,
    zero_add, zero_add, Finset.sum_eq_single_of_mem i (Finset.mem_range.mpr hi)]
  · have hde : depth n d i = depth n 0 i + d.val := by simp [depth]; omega
    rw [hde, Nat.cast_add, add_mul]
  exact fun j _ hj ↦ by rw [hh j hj, mul_zero]

end TopologyByExample.HoehnCopies
