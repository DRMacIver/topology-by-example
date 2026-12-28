/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Signs.Certificates.Binary
public import TopologyByExample.Forcing.Capture.Signs.Certificates.Couple
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# The cost of conditioning a binary table

Let the Fourier coefficients of a probability table be small outside a set of exceptional
columns. We bound the size of the new exceptional set after conditioning. The bound comes
from the second moment of a signed sum of all the new exceptional columns.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing.CaptureSmall

namespace Table

variable {α G : Type*} [Fintype α] [AddCommGroup G] (T : Table G)
  (m : Mass α) (g : α → G)

/-- The mean of the sign at column `a`. -/
def bias (a : G) : ℝ := m.avg fun x ↦ T.val a (g x)

/-- The Fourier biases are at most `δ` away from the exceptions. -/
def Quiet (E : Finset G) (δ : ℝ) : Prop := ∀ a, a ∉ E → |T.bias m g a| ≤ δ

theorem bias_le_one (a : G) : |T.bias m g a| ≤ 1 := by
  unfold bias
  rw [abs_le]
  constructor
  · refine le_trans (m.avg_const (-1)).symm.le (m.mono ?_)
    exact fun x _ ↦ (abs_le.mp (T.abs_val a (g x)).le).1
  · refine le_trans (m.mono ?_) (m.avg_const 1).le
    exact fun x _ ↦ (abs_le.mp (T.abs_val a (g x)).le).2

/-- The sum of absolute values of biases in one translate of a finite set. -/
theorem sum_shift {E : Finset G} {δ : ℝ} (hq : T.Quiet m g E δ) (hδ : 0 ≤ δ)
    (A : Finset G) (a : G) :
    ∑ b ∈ A, |T.bias m g (a + b)| ≤ (E.card : ℝ) + A.card * δ := by
  classical
  let C := A.filter fun b ↦ a + b ∈ E
  have hC : C.card ≤ E.card := Finset.card_le_card_of_injOn (fun b ↦ a + b)
    (fun b hb ↦ (Finset.mem_filter.mp hb).2) (fun _ _ _ _ he ↦ add_left_cancel he)
  calc
    _ ≤ ∑ b ∈ A, (bit (a + b ∈ E) + δ) := by
      refine Finset.sum_le_sum fun b _ ↦ ?_
      by_cases he : a + b ∈ E
      · rw [bit_true he]
        exact (T.bias_le_one _ _ _).trans (le_add_of_nonneg_right hδ)
      rw [bit_false he, zero_add]
      exact hq _ he
    _ = (C.card : ℝ) + A.card * δ := by
      rw [Finset.sum_add_distrib, Finset.sum_const, nsmul_eq_mul]
      congr 1
      have h := Finset.sum_filter (s := A) (p := fun b ↦ a + b ∈ E) (f := fun _ ↦ (1 : ℝ))
      rw [Finset.sum_const, nsmul_eq_mul, mul_one] at h
      refine Eq.trans ?_ h.symm
      exact Finset.sum_congr rfl fun b _ ↦ by by_cases he : a + b ∈ E <;> simp [he]
    _ ≤ _ := add_le_add_left (by exact_mod_cast hC) _

/-- A signed sum of columns. -/
def combination (A : Finset G) (e : G → ℝ) (x : α) : ℝ := ∑ a ∈ A, e a * T.val a (g x)

/-- A row sum bound for the second moment of a signed sum. -/
theorem second_moment {E A : Finset G} {δ : ℝ} (hq : T.Quiet m g E δ) (hδ : 0 ≤ δ)
    {e : G → ℝ} (he : ∀ a, |e a| = 1) :
    m.avg (fun x ↦ T.combination g A e x ^ 2) ≤ A.card * (E.card + A.card * δ) := by
  simp only [combination, sq, Finset.sum_mul_sum, Mass.avg_sum]
  rw [← nsmul_eq_mul, ← Finset.sum_const]
  refine Finset.sum_le_sum fun a _ ↦ le_trans ?_ (T.sum_shift m g hq hδ A a)
  refine Finset.sum_le_sum fun b _ ↦ ?_
  have hx (x : α) : e a * T.val a (g x) * (e b * T.val b (g x)) =
      e a * e b * T.val (a + b) (g x) := by rw [T.add]; ring
  simp_rw [hx]
  rw [Mass.mul_avg]
  refine le_trans (le_abs_self _) ?_
  rw [abs_mul, abs_mul, he, he, one_mul, one_mul]
  exact le_rfl

/-- A bounded weight placed in front of the signed sum can only lower the bound. -/
theorem weighted_second {E A : Finset G} {δ : ℝ} (hq : T.Quiet m g E δ) (hδ : 0 ≤ δ)
    {w : α → ℝ} (hw : ∀ x, |w x| ≤ 1) {e : G → ℝ} (he : ∀ a, |e a| = 1) :
    (m.avg fun x ↦ w x * T.combination g A e x) ^ 2 ≤ A.card * (E.card + A.card * δ) := by
  refine (m.sq_avg _).trans ((m.mono ?_).trans (T.second_moment m g hq hδ he))
  intro x _
  rw [mul_pow]
  refine mul_le_of_le_one_left (sq_nonneg _) ?_
  simpa using pow_le_pow_left₀ (abs_nonneg _) (hw x) 2

/-- Heavy correlations after applying bounded weights. -/
theorem heavy_bound {E A : Finset G} {δ t : ℝ} (hq : T.Quiet m g E δ) (hδ : 0 ≤ δ)
    {w : α → ℝ} (hw : ∀ x, |w x| ≤ 1) (ht : 0 ≤ t)
    (ha : ∀ a ∈ A, t ≤ |m.avg (fun x ↦ w x * T.val a (g x))|) :
    (A.card : ℝ) * (t ^ 2 - δ) ≤ E.card := by
  let f a := m.avg fun x ↦ w x * T.val a (g x)
  let e (a : G) : ℝ := if 0 ≤ f a then 1 else -1
  have he (a) : |e a| = 1 := by unfold e; split <;> simp
  have hex (a) : e a * f a = |f a| := by
    unfold e
    split
    · rw [one_mul, abs_of_nonneg ‹_›]
    · rw [neg_one_mul, abs_of_neg (lt_of_not_ge ‹_›)]
  have hm : A.card * t ≤ m.avg (fun x ↦ w x * T.combination g A e x) := by
    simp only [combination, Finset.mul_sum, Mass.avg_sum]
    rw [← nsmul_eq_mul, ← Finset.sum_const]
    refine Finset.sum_le_sum fun a h ↦ ?_
    have hl := ha a h
    change t ≤ |f a| at hl
    rw [← hex] at hl
    refine hl.trans_eq ?_
    unfold f
    rw [← Mass.mul_avg]
    exact m.congr fun x _ ↦ by ring
  have h := (pow_le_pow_left₀ (by positivity) hm 2).trans
    (T.weighted_second m g hq hδ hw he)
  by_cases hz : A.card = 0
  · simp [hz]
  have hp : (0 : ℝ) < A.card := by positivity
  apply le_of_mul_le_mul_left _ hp
  linarith

end Table

end TopologyByExample.Forcing.CaptureSmall
