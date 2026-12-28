/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Basic.Real.Basic
public import Mathlib.Algebra.Order.Group.MinMax
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity

/-!
# Bounded variation of a backwards recursion

At each level use the value from the next level, incremented by two,
unless a threshold cuts this down. Once the next value exceeds the
threshold the result is zero. Changes to the thresholds propagate with
at most their total variation.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.ShiftIdeals

/-- The total permitted variation from level n onward. -/
def budget (n : ℕ) : ℝ := 1 / (n + 1 : ℝ)

theorem budget_pos (n : ℕ) : 0 < budget n := by
  unfold budget
  positivity

theorem budget_le_one (n : ℕ) : budget n ≤ 1 := by
  unfold budget
  rw [div_le_iff₀ (by positivity)]
  linarith [Nat.cast_nonneg (α := ℝ) n]

theorem budget_drop (n : ℕ) : 0 < budget n - budget (n + 1) := by
  apply sub_pos.mpr
  unfold budget
  exact one_div_lt_one_div_of_lt (by positivity) (by push_cast; linarith)

/-- Increment by two, cut down to zero if the argument exceeds the threshold. -/
def step (r x : ℝ) := min (x + 2) (max 0 (r - x))

theorem step_of_le {r x : ℝ} (hx : 0 ≤ x) (h : r ≤ x) : step r x = 0 := by
  rw [step, max_eq_left (sub_nonpos.mpr h), min_eq_right (by linarith)]

theorem step_of_ge {r x : ℝ} (h : 2 * x + 2 ≤ r) : step r x = x + 2 :=
  min_eq_left ((show x + 2 ≤ r - x by linarith).trans (le_max_right _ _))

theorem step_variation {r s x y a b : ℝ} (hn : 0 ≤ b) (hx : |x - y| ≤ b)
    (hr : |r - s| ≤ a - b) : |step r x - step s y| ≤ a := by
  obtain ⟨hx₁, hx₂⟩ := abs_le.mp hx
  obtain ⟨hr₁, hr₂⟩ := abs_le.mp hr
  refine (abs_min_sub_min_le_max _ _ _ _).trans (max_le ?_ ?_)
  · exact abs_le.mpr ⟨by linarith, by linarith⟩
  refine (abs_max_sub_max_le_max _ _ _ _).trans (max_le ?_ ?_)
  · rw [sub_self, abs_zero]
    linarith
  exact abs_le.mpr ⟨by linarith, by linarith⟩

/-- Apply the threshold rule k times, starting at level n. -/
def run (R : ℕ → ℝ) (n : ℕ) : ℕ → ℝ
  | 0 => 0
  | k + 1 => step (R n) (run R (n + 1) k)

/-- Recursion from a terminal zero at level m back to level n. -/
def response (R : ℕ → ℝ) (m n : ℕ) : ℝ := run R n (m - n)

theorem response_nonneg (R : ℕ → ℝ) (m n : ℕ) : 0 ≤ response R m n := by
  suffices ∀ k n, 0 ≤ run R n k from this _ _
  intro k
  induction k with
  | zero => simp [run]
  | succ k ih =>
    intro n
    rw [run, step]
    exact le_min (add_nonneg (ih _) (by norm_num)) (le_max_left _ _)

theorem response_end (R : ℕ → ℝ) {m n : ℕ} (h : m ≤ n) : response R m n = 0 := by
  simp [response, Nat.sub_eq_zero_of_le h, run]

theorem response_eq {R : ℕ → ℝ} {m : ℕ} (h : ∀ n ≥ m, R n = 0) (n : ℕ) :
    response R m n = step (R n) (response R m (n + 1)) := by
  by_cases hn : n < m
  · unfold response
    rw [show m - n = m - (n + 1) + 1 by omega, run]
  rw [response_end _ (by omega : m ≤ n), response_end _ (by omega : m ≤ n + 1),
    h n (by omega), step_of_le le_rfl le_rfl]

theorem response_variation {R S : ℕ → ℝ} {m l j : ℕ} (hR : ∀ n ≥ m, R n = 0)
    (hS : ∀ n ≥ l, S n = 0) (h : ∀ n ≥ j, |R n - S n| ≤ budget n - budget (n + 1)) :
    |response R m j - response S l j| ≤ budget j := by
  suffices ∀ (k n : ℕ), m ≤ n + k → l ≤ n + k → j ≤ n →
      |response R m n - response S l n| ≤ budget n from
    this (m + l) j (by omega) (by omega) le_rfl
  intro k
  induction k with
  | zero =>
    intro n hm hl _
    rw [response_end _ (by omega : m ≤ n), response_end _ (by omega : l ≤ n),
      sub_self, abs_zero]
    exact (budget_pos n).le
  | succ k ih =>
    intro n hm hl hn
    rw [response_eq hR, response_eq hS]
    exact step_variation (budget_pos _).le (ih (n + 1) (by omega) (by omega) (by omega))
      (h n hn)

end TopologyByExample.ShiftIdeals
