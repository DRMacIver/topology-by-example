/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Signs.Certificates.Samples
public import Mathlib.Analysis.SpecialFunctions.Trigonometric.Series
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity

/-!
# Short lists of letters with small Fourier coefficients

Sampling a finite family of balanced signs independently produces a single short list
on which the means of all the signs are small. Repetitions of a letter are harmless.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing.CaptureSmall

namespace Mass

open Real

variable {α : Type*} [Fintype α] (m : Mass α) {f : α → ℝ}

private theorem avg_exp_sign (hf : ∀ a, f a = 1 ∨ f a = -1) (hm : m.avg f = 0) (t : ℝ) :
    m.avg (fun a ↦ exp (t * f a)) ≤ exp (t ^ 2 / 2) := by
  have he : m.avg (fun a ↦ exp (t * f a)) =
      m.avg (fun a ↦ cosh t + sinh t * f a) := by
    refine m.congr fun a _ ↦ ?_
    rcases hf a with h | h <;> rw [h, Real.cosh_eq, Real.sinh_eq]
    · rw [mul_one]
      ring
    · rw [mul_neg_one]
      ring
  rw [he, avg_add, avg_const, mul_avg, hm, mul_zero, add_zero]
  exact cosh_le_exp_half_sq _

private theorem avg_upper_tail (r : ℕ) {t : ℝ} (ht : 0 ≤ t)
    (hf : ∀ a, f a = 1 ∨ f a = -1) (hm : m.avg f = 0) :
    (m.sample r).avg (fun u ↦ bit (r * t ≤ ∑ i, f (u i))) ≤ exp (-(r * t ^ 2 / 2)) := by
  apply le_of_mul_le_mul_right _ (exp_pos (r * t ^ 2))
  rw [← avg_mul, ← exp_add, show -(r * t ^ 2 / 2) + r * t ^ 2 = (r : ℝ) * (t ^ 2 / 2)
    from by ring, Real.exp_natCast_mul r (t ^ 2 / 2)]
  refine le_trans ?_ (pow_le_pow_left₀ (m.avg_nonneg (f := fun a ↦ exp (t * f a))
    (fun _ ↦ (exp_pos _).le)) (m.avg_exp_sign hf hm t) r)
  rw [← avg_pow]
  refine (m.sample r).mono fun u _ ↦ ?_
  rw [← Real.exp_sum, ← Finset.mul_sum]
  by_cases h : r * t ≤ ∑ i, f (u i)
  · rw [bit_true h, one_mul]
    exact exp_le_exp.mpr (by nlinarith [mul_le_mul_of_nonneg_left h ht])
  rw [bit_false h, zero_mul]
  exact (exp_pos _).le

/-- Two-sided exponential estimate for sampling a balanced column. -/
theorem avg_tail (r : ℕ) {t : ℝ} (ht : 0 ≤ t)
    (hf : ∀ a, f a = 1 ∨ f a = -1) (hm : m.avg f = 0) :
    (m.sample r).avg (fun u ↦ bit (r * t ≤ |∑ i, f (u i)|)) ≤
      2 * exp (-(r * t ^ 2 / 2)) := by
  have hg (a) : -f a = 1 ∨ -f a = -1 := by rcases hf a with h | h <;> simp [h]
  have hn : m.avg (fun x ↦ -f x) = 0 := by
    simpa [hm] using m.mul_avg f (-1)
  rw [two_mul]
  refine le_trans ?_ (add_le_add (m.avg_upper_tail r ht hf hm) (m.avg_upper_tail r ht hg hn))
  rw [← avg_add]
  refine (m.sample r).mono fun u _ ↦ ?_
  rw [Finset.sum_neg_distrib]
  rcases le_total 0 (∑ i, f (u i)) with hp | hp
  · rw [abs_of_nonneg hp]
    exact le_add_of_nonneg_right (bit_nonneg _)
  · rw [abs_of_nonpos hp]
    exact le_add_of_nonneg_left (bit_nonneg _)

/-- A list with all prescribed means small. -/
theorem short_list {ι : Type*} [Fintype ι] (F : ι → α → ℝ)
    (hf : ∀ i a, F i a = 1 ∨ F i a = -1) (hm : ∀ i, m.avg (F i) = 0)
    (r : ℕ) {t : ℝ} (ht : 0 ≤ t)
    (hr : Fintype.card ι * (2 * exp (-(r * t ^ 2 / 2))) < 1) :
    ∃ u : Fin r → α, ∀ i, |∑ j, F i (u j)| < r * t := by
  by_contra! h
  let b (u : Fin r → α) i := r * t ≤ |∑ j, F i (u j)|
  have H := ((m.sample r).avg_exists b (fun i ↦ m.avg_tail r ht (hf i) (hm i))).trans_lt hr
  exact H.not_ge ((m.sample r).avg_const (1 : ℝ) ▸
    (m.sample r).mono (f := fun _ ↦ (1 : ℝ)) (fun u _ ↦ (bit_true (h u)).ge))

end Mass

end TopologyByExample.Forcing.CaptureSmall
