/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.Resolved.CpSignals
public import Mathlib.Topology.Algebra.InfiniteSum.Real
import Mathlib.Analysis.SpecificLimits.Basic

/-!
# A weighted summability condition on the target of a pointwise map

Each step spends a fraction x/(1+x) of the remaining budget. Multiply
the expense by one plus the absolute value at the control point.
Discounting the output by those same weights recovers the expenses.
If their sum is strictly less than one, dividing each expense by the
budget left after that step recovers a null sequence of inputs.

This file was written by Codex (OpenAI's GPT-6 model) under the direction
of Evgenii Pavlov.
-/

@[expose] public noncomputable section

open Set Filter Topology Function

namespace TopologyByExample.OpenProblems.Resolved.CpSignals

variable {X : Type} [TopologicalSpace X]

/-- Discount an output by the values of the control function. -/
def charge (z : ℕ → X) (y : ℕ → ℝ) (f : CpSpace X) (n : ℕ) :=
  y n / (1 + |f.val (z n)|)

/-- Nonnegative outputs for which a continuous function makes the charges summable. -/
def cone (z : ℕ → X) :=
  {y : ℕ → ℝ | (∀ n, 0 ≤ y n) ∧ ∃ f : CpSpace X, Summable (charge z y f)}

/-- Budget before the next step. -/
def budget (x : ℕ → ℝ) : ℕ → ℝ
  | 0 => 1
  | n + 1 => budget x n / (1 + x n)

/-- The output amplifies the individual expenses by the controls. -/
def send (z : ℕ → X) (x : ℕ → ℝ) (f : CpSpace X) (n : ℕ) :=
  (budget x n - budget x (n + 1)) * (1 + |f.val (z n)|)

/-- What remains of the initial unit after a finite number of charges. -/
def left (w : ℕ → ℝ) (n : ℕ) := 1 - ∑ i ∈ Finset.range n, w i

/-- The ratio of a charge to the amount left just after it. -/
def recover (w : ℕ → ℝ) (n : ℕ) := w n / left w (n + 1)

theorem left_succ (w : ℕ → ℝ) (n : ℕ) : left w (n + 1) = left w n - w n := by
  simp only [left, Finset.sum_range_succ, sub_add_eq_sub_sub]

theorem budget_pos {x : ℕ → ℝ} (hx : ∀ n, 0 ≤ x n) (n : ℕ) : 0 < budget x n := by
  induction n with
  | zero => simp [budget]
  | succ n ih => rw [budget]; exact div_pos ih (by have := hx n; positivity)

theorem send_charge (z : ℕ → X) (x : ℕ → ℝ) (f : CpSpace X) (n : ℕ) :
    charge z (send z x f) f n = budget x n - budget x (n + 1) := by
  exact mul_div_cancel_right₀ _ (by positivity)

theorem left_charge (z : ℕ → X) (x : ℕ → ℝ) (f : CpSpace X) (n : ℕ) :
    left (charge z (send z x f) f) n = budget x n := by
  induction n with
  | zero => simp [left, budget]
  | succ n ih => rw [left_succ, send_charge, ih]; ring

theorem recover_send (z : ℕ → X) {x : ℕ → ℝ} (hx : ∀ n, 0 ≤ x n)
    (f : CpSpace X) (n : ℕ) : recover (charge z (send z x f) f) n = x n := by
  rw [recover, left_charge, send_charge, div_eq_iff (budget_pos hx _).ne']
  rw [budget]
  have := hx n
  field_simp
  ring

theorem send_mem (z : ℕ → X) {x : ℕ → ℝ} (hx : ∀ n, 0 ≤ x n) (f : CpSpace X) :
    send z x f ∈ cone z := by
  have h (n : ℕ) : 0 ≤ budget x n - budget x (n + 1) := by
    rw [budget]
    exact sub_nonneg.mpr (div_le_self (budget_pos hx n).le (le_add_of_nonneg_right (hx n)))
  refine ⟨fun n ↦ mul_nonneg (h n) (by positivity), f, ?_⟩
  apply summable_of_sum_range_le (fun n ↦ by rw [send_charge]; exact h n) (c := 1)
  intro n
  exact sub_nonneg.mp ((left_charge z x f n).symm ▸ (budget_pos hx n).le :
    0 ≤ left (charge z (send z x f) f) n)

theorem recover_good (z : ℕ → X) {y : ℕ → ℝ} (hy : ∀ n, 0 ≤ y n)
    (f : CpSpace X) (hs : Summable (charge z y f)) (h : ∑' n, charge z y f n < 1) :
    (∀ n, 0 ≤ recover (charge z y f) n) ∧
    Tendsto (recover (charge z y f)) atTop (𝓝 0) ∧
    send z (recover (charge z y f)) f = y := by
  let w := charge z y f
  have hw (i : ℕ) : 0 ≤ w i := div_nonneg (hy i) (by positivity)
  have hl (n : ℕ) : 0 < left w n :=
    sub_pos.mpr ((hs.sum_le_tsum (Finset.range n) (fun i _ ↦ hw i)).trans_lt h)
  refine ⟨fun n ↦ div_nonneg (hw n) (hl _).le, ?_, ?_⟩
  · have ht : Tendsto (left w) atTop (𝓝 (1 - ∑' n, w n)) :=
      tendsto_const_nhds.sub hs.hasSum.tendsto_sum_nat
    have ht' := hs.tendsto_atTop_zero.div
      (ht.comp (tendsto_add_atTop_nat 1)) (sub_pos.mpr h).ne'
    rw [zero_div] at ht'
    exact ht'
  · have hb (n : ℕ) : budget (recover w) n = left w n := by
      induction n with
      | zero => simp [budget, left]
      | succ n ih =>
        rw [budget, ih, recover, div_eq_iff (by have := hw n; have := hl (n + 1); positivity)]
        rw [mul_add, mul_one, mul_div_cancel₀ _ (hl _).ne', left_succ, sub_add_cancel]
    funext n
    change (budget (recover w) n - budget (recover w) (n + 1)) * _ = _
    rw [hb, hb, left_succ, sub_sub_cancel]
    exact div_mul_cancel₀ _ (by positivity)

end TopologyByExample.OpenProblems.Resolved.CpSignals
