/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointSweep.RuleNorm
public import TopologyByExample.Theorems.FixedPointSweep.Blend
public import TopologyByExample.Theorems.FixedPointSweep.Perturb
import Mathlib.Tactic.Linarith

/-!
# A cutoff translation in finite-dimensional normed spaces

The cutoff is one on an inner ball, zero beyond a larger ball
and linear with respect to the radius between the two. A small
enough translation multiplied by this cutoff is a contraction.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology

namespace TopologyByExample.FixedPointIndex.Sweep

variable {X : Type*} [NormedAddCommGroup X] {v x : X} {r d : ℝ}

/-- A radial cutoff with transition length d. -/
def tent (r d : ℝ) (x : X) := clip ((r + d - ‖x‖) / d)

theorem clip_estimate (s t : ℝ) : |clip s - clip t| ≤ |s - t| := by
  unfold clip
  rw [max_comm 0, max_comm 0, min_comm 1, min_comm 1]
  refine (abs_max_sub_max_le_abs _ _ _).trans ?_
  have h₁ := le_abs_self (s - t)
  have h₂ := neg_le_abs (s - t)
  rw [abs_le, min_def, min_def]
  split_ifs <;> constructor <;> linarith

theorem tent_estimate (hd : 0 < d) (r : ℝ) (x y : X) :
    |tent r d x - tent r d y| ≤ dist x y / d := by
  refine (clip_estimate _ _).trans ?_
  rw [← sub_div, sub_sub_sub_cancel_left, abs_div, abs_of_pos hd, abs_sub_comm,
    dist_eq_norm]
  exact div_le_div_of_nonneg_right (abs_norm_sub_norm_le x y) hd.le

theorem tent_in (hd : 0 < d) (hx : ‖x‖ ≤ r) : tent r d x = 1 := by
  have h : 1 ≤ (r + d - ‖x‖) / d := (one_le_div hd).mpr (by linarith)
  simp [tent, clip, min_eq_left h]

theorem tent_out (hd : 0 < d) (hx : r + d ≤ ‖x‖) : tent r d x = 0 :=
  max_eq_left ((min_le_right _ _).trans (div_nonpos_of_nonpos_of_nonneg
    (sub_nonpos.mpr hx) hd.le))

variable [NormedSpace ℝ X]

theorem tent_smul_le (r d : ℝ) (v x : X) : ‖tent r d x • v‖ ≤ ‖v‖ := by
  have ht : tent r d x ∈ Icc (0 : ℝ) 1 := clip_mem _
  rw [norm_smul, Real.norm_eq_abs, abs_of_nonneg ht.1]
  exact mul_le_of_le_one_left (norm_nonneg _) ht.2

theorem tent_small (hd : 0 < d) (hv : ‖v‖ ≤ d / 2) (r : ℝ) (x y : X) :
    dist (tent r d x • v) (tent r d y • v) ≤ dist x y / 2 := by
  rw [dist_eq_norm, ← sub_smul, norm_smul, Real.norm_eq_abs]
  refine (mul_le_mul (tent_estimate hd r x y) hv (norm_nonneg _) (by positivity)).trans ?_
  rw [← mul_div_assoc, div_mul_cancel₀ _ hd.ne']

theorem tent_homeo [CompleteSpace X] (hd : 0 < d) (hv : ‖v‖ ≤ d / 2) (r : ℝ) :
    ∃ h : X ≃ₜ X, ∀ x, h x = x + tent r d x • v :=
  perturb (tent_small hd hv r)

end TopologyByExample.FixedPointIndex.Sweep
