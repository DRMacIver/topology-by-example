/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp1608.Phases
public import Mathlib.Analysis.SpecificLimits.Basic

/-!
# Open saturation for the plane decomposition

Matching the phase at a remote level cancels the large term at the preceding level.
The two residual errors decay faster than the Lipschitz loss in reconstructing the
first two coordinates.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

open Set Topology Filter TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1608

private theorem one_back (z x : Plane) (i : ℕ) :
    |coord i z - coord i x| ≤ 8 * |coord (i + 1) z - coord (i + 1) x| +
      scale i * |coord (i + 2) z - coord (i + 2) x| := by
  rw [coord_eq i z, coord_eq i x, add_sub_add_comm, ← mul_sub]
  refine (abs_add_le _ _).trans (add_le_add (wave_lip _ _) ?_)
  rw [abs_mul, abs_of_pos (scale_pos _)]

private theorem recover {z x : Plane} (i : ℕ) {c : ℝ}
    (hi : |coord i z - coord i x| ≤ c) (hj : |coord (i + 1) z - coord (i + 1) x| ≤ c) :
    dist z x ≤ 9 ^ i * c := by
  induction i generalizing c with
  | zero => rw [pow_zero, one_mul, Prod.dist_eq, Real.dist_eq, Real.dist_eq]; exact max_le hi hj
  | succ i ih =>
    have h : |coord i z - coord i x| ≤ 9 * c := by
      have hk := (mul_le_of_le_one_left (abs_nonneg _) (show scale i ≤ 1 by
        linarith [scale_bound i])).trans hj
      linarith [one_back z x i]
    rw [pow_succ, mul_assoc]
    exact ih h (by linarith [abs_nonneg (coord (i + 1) z - coord (i + 1) x)])

private theorem matched {z x : Plane} (n : ℕ)
    (hi : |coord (n + 2) z - coord (n + 2) x| ≤ 5)
    (hj : |coord (n + 3) z - coord (n + 3) x| ≤ 5)
    (he : wave (coord (n + 2) z) = wave (coord (n + 2) x)) :
    dist z x ≤ (45 / 128 : ℝ) * (9 / 128) ^ n := by
  have h1 : |coord (n + 1) z - coord (n + 1) x| ≤ 5 * scale n := by
    rw [coord_eq (n + 1) z, coord_eq (n + 1) x, he, add_sub_add_left_eq_sub, ← mul_sub,
      abs_mul, abs_of_pos (scale_pos _), mul_comm (5 : ℝ)]
    exact mul_le_mul (scale_step _) hj (abs_nonneg _) (scale_pos _).le
  have h0 : |coord n z - coord n x| ≤ 45 * scale n := by
    have h := mul_le_mul_of_nonneg_left hi (scale_pos n).le
    linarith [one_back z x n]
  have hb := recover n h0 (by linarith [scale_pos n])
  convert hb using 1
  unfold scale
  rw [pow_succ, div_pow, div_pow]
  ring

/-- Saturating an open set by the classes gives another open set. -/
theorem saturation_open (U : Set Plane) (hU : IsOpen U) :
    IsOpen {y | ∃ x ∈ U, Rel y x} := by
  apply isOpen_iff_mem_nhds.mpr
  rintro y ⟨x, hx, hyx⟩
  obtain ⟨ε, hε, hsub⟩ := Metric.isOpen_iff.mp hU x hx
  have ht : Tendsto (fun n : ℕ ↦ (45 / 128 : ℝ) * (9 / 128) ^ n) atTop (𝓝 0) := by
    simpa using (tendsto_pow_atTop_nhds_zero_of_lt_one
      (by norm_num : (0 : ℝ) ≤ 9 / 128) (by norm_num)).const_mul (45 / 128)
  obtain ⟨n, hn⟩ := (ht.eventually_lt_const hε).exists
  have near (i : ℕ) : ∀ᶠ y' in 𝓝 y, |coord i y' - coord i y| < 1 := by
    simp only [← Real.dist_eq]
    exact (coord_cont i).continuousAt (Metric.ball_mem_nhds _ (by norm_num : (0 : ℝ) < 1))
  apply mem_of_superset (inter_mem (near (n + 2)) (near (n + 3)))
  intro y' hy'
  let s : unitInterval := ⟨_, wave_mem (coord (n + 2) x)⟩
  obtain ⟨z, hz, hs, _⟩ := prescribe y' (n + 2) s
  refine ⟨z, hsub (Metric.mem_ball.mpr (lt_of_le_of_lt ?_ hn)), hz⟩
  have close (i : ℕ) (hi : |coord i y' - coord i y| < 1) :
      |coord i z - coord i x| ≤ 5 := by
    have h1 := (rel_equivalence.symm hz) i
    have h2 := hyx i
    linarith [abs_sub_le (coord i z) (coord i y') (coord i y),
      abs_sub_le (coord i z) (coord i y) (coord i x)]
  apply matched n (close _ hy'.1) (close _ hy'.2)
  rw [hs, wave_slot]

end TopologyByExample.OpenProblems.Solutions.TbeOp1608
