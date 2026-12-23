/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.Resolved.FanContract
import Mathlib.Tactic.Linarith

/-!
# Damping and estimates for a null-sequence encoding

At each step the projection s of the state r moves towards zero by δ before the next
input is added. This damping ensures that the state tends to zero. Output the current
state minus the next projection. The bounds permit infinitely many parallel copies.

This file was written by OpenAI Codex (GPT-6) under the direction of Evgenii Pavlov.
-/

@[expose] public noncomputable section
open Set Filter Topology

namespace TopologyByExample.OpenProblems.Solutions.Carry

/-- Move a scalar towards zero by at most δ, stopping at zero. -/
def damp (δ t : ℝ) : ℝ := max (t - δ) 0 + min (t + δ) 0

theorem continuous_damp (δ : ℝ) : Continuous (damp δ) :=
  ((continuous_id.sub continuous_const).max continuous_const).add
    ((continuous_id.add continuous_const).min continuous_const)

variable {δ : ℝ}

theorem damp_size (hd : 0 < δ) (t : ℝ) :
    |damp δ t| = max (|t| - δ) 0 ∧ |damp δ t - t| ≤ δ := by
  unfold damp
  rcases le_total 0 t with h | h
  · rw [min_eq_right (by linarith : 0 ≤ t + δ), add_zero,
      abs_of_nonneg (le_max_right ..), abs_of_nonneg h]
    refine ⟨rfl, abs_le.mpr ?_⟩
    have := le_max_left (t - δ) 0
    rcases max_choice (t - δ) 0 with e | e <;> constructor <;> linarith
  · rw [max_eq_right (by linarith : t - δ ≤ 0), zero_add,
      abs_of_nonpos (min_le_right ..), abs_of_nonpos h]
    refine ⟨?_, abs_le.mpr ?_⟩
    · rcases le_total (t + δ) 0 with e | e
      · rw [min_eq_left e, max_eq_left (by linarith : 0 ≤ -t - δ)]
        linarith
      · rw [min_eq_right e, max_eq_right (by linarith : -t - δ ≤ 0), neg_zero]
    · have := min_le_left (t + δ) 0
      rcases min_choice (t + δ) 0 with e | e <;> constructor <;> linarith


/-- The inequalities needed from the projections. -/
structure Run (δ : ℝ) (b : Weight) (x y r s : ℕ → ℝ) : Prop where
  init : s 0 = r 0
  move : ∀ i, r (i + 1) = damp δ (s i) + x i
  split : ∀ i, r i = y i + s (i + 1)
  size : ∀ i, |s i| ≤ |r i|
  out : ∀ i, |y i| ≤ |r i|
  gap : ∀ i, |r i - s i| ≤ |y i|
  change : ∀ i, |s i - s (i + 1)| ≤ |y i|
  large : ∀ i, 2 * δ + b.val * FanAverage.q (r 0) < |y i| →
    |s i - s (i + 1)| ≤ |s i - r (i + 1)|
  signal : b.val * FanAverage.q (s 1) ≤ |y 0|

namespace Run

variable {b : Weight} {x y r s : ℕ → ℝ} (h : Run δ b x y r s)
include h

theorem tends (hd : 0 < δ) (hx : Tendsto x atTop (𝓝 0)) : Tendsto y atTop (𝓝 0) := by
  refine Metric.tendsto_nhds.mpr fun ε he ↦ ?_
  obtain ⟨N, hN⟩ := eventually_atTop.1 (Metric.tendsto_nhds.mp hx
    (min ε (δ / 2)) (lt_min he (half_pos hd)))
  have step (i : ℕ) (hi : N ≤ i) : |r (i + 1)| < ε ∨ |r (i + 1)| < |r i| - δ / 2 := by
    have hx' := hN i hi
    rw [Real.dist_eq, sub_zero, lt_min_iff] at hx'
    have hw := abs_add_le (damp δ (s i)) (x i)
    rw [← h.move i, (damp_size hd _).1] at hw
    rcases max_choice (|s i| - δ) 0 with e | e
    · right
      linarith [h.size i]
    · left
      linarith
  have hit : ∃ i ≥ N, |r i| < ε := by
    by_contra! hn
    have bound (k : ℕ) : |r (N + k)| ≤ |r N| - k * (δ / 2) := by
      induction k with
      | zero => simp
      | succ k ih =>
        have h' := (step (N + k) (by omega)).resolve_left
          (not_lt.mpr (hn _ (by omega)))
        rw [← Nat.add_assoc, Nat.cast_succ]
        linarith
    obtain ⟨k, hk⟩ := exists_nat_gt (|r N| / (δ / 2))
    have := (div_lt_iff₀ (half_pos hd)).mp hk
    linarith [bound k, abs_nonneg (r (N + k))]
  obtain ⟨i, hi, hsmall⟩ := hit
  filter_upwards [eventually_ge_atTop i] with n hn
  rw [Real.dist_eq, sub_zero]
  refine lt_of_le_of_lt (h.out n) ?_
  induction n, hn using Nat.le_induction with
  | base => exact hsmall
  | succ n hn ih =>
    rcases step n (hi.trans hn) with ht | ht
    · exact ht
    · linarith

end Run
end TopologyByExample.OpenProblems.Solutions.Carry
