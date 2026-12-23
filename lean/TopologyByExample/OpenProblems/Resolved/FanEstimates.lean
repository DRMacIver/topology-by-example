/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.Resolved.FanDynamics
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity

/-!
# Uniform estimates for a single run

The carry can start arbitrarily large. To bound an output, first bound the change
in the projection and the gap from the state to its projection. Their sum bounds
the output. In the reverse direction, two successive outputs control the input.
The first output alone detects the weighted magnitude of the initial state.

This file was written by OpenAI Codex (GPT-6) under the direction of Evgenii Pavlov.
-/

public section

namespace TopologyByExample.OpenProblems.Solutions.Carry.Run

open FanAverage

private theorem q_add_le (u v : ℝ) : q (u + v) - q v ≤ |u| := by
  unfold q
  rw [div_sub_div _ _ (by positivity) (by positivity), div_le_iff₀ (by positivity)]
  have hprod : 1 ≤ (1 + |u + v|) * (1 + |v|) :=
    one_le_mul_of_one_le_of_one_le (le_add_of_nonneg_right (abs_nonneg _))
      (le_add_of_nonneg_right (abs_nonneg _))
  refine le_trans ?_ (le_mul_of_one_le_right (abs_nonneg u) hprod)
  linarith only [abs_add_le u v]

variable {δ : ℝ} {b : Weight} {x y r s : ℕ → ℝ} (h : Run δ b x y r s)
include h

theorem detect : b.val * q (r 0) ≤ 2 * |y 0| := by
  have hup := mul_le_mul_of_nonneg_left (q_add_le (y 0) (s 1)) b.property.1.le
  rw [h.split 0]
  linarith only [hup, h.signal, mul_le_of_le_one_left (abs_nonneg (y 0)) b.property.2]

theorem lower (hd : 0 < δ) {M : ℝ} (_hM : 0 ≤ M) (hy : ∀ i, |y i| ≤ M) (i : ℕ) :
    |x i| ≤ 2 * M + δ := by
  obtain ⟨l₁, u₁⟩ := abs_le.mp ((h.gap (i + 1)).trans (hy _))
  obtain ⟨l₂, u₂⟩ := abs_le.mp ((h.change i).trans (hy _))
  obtain ⟨l₃, u₃⟩ := abs_le.mp (damp_size hd (s i)).2
  apply abs_le.mpr
  constructor <;> linarith [h.move i]

theorem upper (hd : 0 < δ) {M : ℝ} (hM : 0 ≤ M) (hx : ∀ i, |x i| ≤ M) (i : ℕ) :
    |y i| ≤ 3 * M + 5 * δ + 2 * b.val * q (r 0) := by
  have hq := mul_nonneg b.property.1.le (q_nonneg (r 0))
  have step (j : ℕ) : |s j - r (j + 1)| ≤ M + δ := by
    obtain ⟨l₁, u₁⟩ := abs_le.mp (hx j)
    obtain ⟨l₂, u₂⟩ := abs_le.mp (damp_size hd (s j)).2
    apply abs_le.mpr
    constructor <;> linarith [h.move j]
  have drift (j : ℕ) : |s j - s (j + 1)| ≤ M + 2 * δ + b.val * q (r 0) := by
    rcases le_or_gt |y j| (2 * δ + b.val * q (r 0)) with hj | hj
    · exact (h.change j).trans (by linarith)
    · exact ((h.large j hj).trans (step j)).trans (by linarith)
  have gap' : |r i - s i| ≤ 2 * M + 3 * δ + b.val * q (r 0) := by
    cases i with
    | zero =>
      rw [h.init, sub_self, abs_zero]
      linarith
    | succ j =>
      obtain ⟨l₁, u₁⟩ := abs_le.mp (step j)
      obtain ⟨l₂, u₂⟩ := abs_le.mp (drift j)
      apply abs_le.mpr
      constructor <;> linarith
  obtain ⟨l₁, u₁⟩ := abs_le.mp gap'
  obtain ⟨l₂, u₂⟩ := abs_le.mp (drift i)
  apply abs_le.mpr
  constructor <;> linarith [h.split i]

end TopologyByExample.OpenProblems.Solutions.Carry.Run
