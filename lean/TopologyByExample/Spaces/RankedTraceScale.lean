/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Analysis.SpecificLimits.Basic
import Mathlib.Tactic.Linarith

/-!
# Weights with superpolynomial decay

The weight of the next digit is eventually smaller than
any fixed power of the current weight, even after rescaling.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.RankedTrace

/-- The size of a digit in the real-valued encoding. -/
noncomputable def scale : ℕ → ℝ
  | 0 => 1 / 4
  | n + 1 => (scale n / 4) ^ (n + 2)

theorem scale_pos (n : ℕ) : 0 < scale n := by
  induction n with
  | zero => norm_num [scale]
  | succ n ih => rw [scale]; positivity

theorem scale_le (n : ℕ) : scale n ≤ 1 := by
  induction n with
  | zero => norm_num [scale]
  | succ n ih =>
    rw [scale]
    exact pow_le_one₀ (by have := scale_pos n; positivity) (by linarith)

theorem scale_next (n : ℕ) : scale (n + 1) ≤ scale n / 4 := by
  rw [scale]
  exact pow_le_of_le_one (by have := scale_pos n; positivity)
    (by linarith [scale_le n]) (by omega)

theorem scale_anti : Antitone scale :=
  antitone_nat_of_succ_le fun n ↦ (scale_next n).trans (by linarith [scale_pos n])

theorem scale_decay (n i : ℕ) : scale (i + n) ≤ (1 / 2 : ℝ) ^ i * scale n := by
  induction i with
  | zero => simp
  | succ i ih =>
    rw [Nat.succ_add, pow_succ]
    linarith [scale_next (i + n), scale_pos (i + n)]

theorem scale_summable : Summable scale := by
  refine Summable.of_nonneg_of_le (fun n ↦ (scale_pos n).le) (fun n ↦ ?_)
    (summable_geometric_two.mul_right (scale 0))
  exact scale_decay 0 n

theorem scale_small (k : ℕ) {c : ℝ} (hc : 0 < c) :
    ∀ᶠ n in atTop, 2 * scale (n + 1) < c * (scale n / 2) ^ k := by
  filter_upwards [eventually_ge_atTop k, scale_summable.tendsto_atTop_zero.eventually
    (gt_mem_nhds hc)] with n h hk
  have hp := scale_pos n
  have hl := scale_le n
  calc
    _ ≤ 2 * (scale n / 4) ^ (k + 1) := by
      rw [scale]
      exact mul_le_mul_of_nonneg_left (pow_le_pow_of_le_one
        (by positivity) (by linarith) (by omega)) (by norm_num)
    _ = scale n / 2 * (scale n / 4) ^ k := by rw [pow_succ]; ring
    _ < _ := by
      have h' : scale n / 2 < c := by linarith [show scale n < c from hk]
      exact (mul_lt_mul_of_pos_right h' (by positivity)).trans_le
        (mul_le_mul_of_nonneg_left (pow_le_pow_left₀ (by positivity) (by linarith) _) hc.le)

end TopologyByExample.RankedTrace
