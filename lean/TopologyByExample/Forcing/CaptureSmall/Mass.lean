/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Algebra.BigOperators.Ring.Finset
public import Mathlib.Algebra.Order.BigOperators.Ring.Finset
public import Mathlib.Basic.Real.Basic
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Finite probability tables

Expectation, sampling with replacement and conditioning are used in the choice of finite
sets of codes. The description in terms of finitely many weights allows the same arguments
for a uniform sample with repeated codes.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing.CaptureSmall

/-- A probability distribution on a finite set. -/
structure Mass (α : Type*) [Fintype α] where
  /-- Point weights. -/
  wt : α → ℝ
  /-- No weight is negative. -/
  nonneg : ∀ a, 0 ≤ wt a
  /-- Total mass is one. -/
  total : ∑ a, wt a = 1

namespace Mass

variable {α β : Type*} [Fintype α] [Fintype β] (m : Mass α)

/-- Weighted mean. -/
def avg (f : α → ℝ) : ℝ := ∑ a, m.wt a * f a

/-- A point-mass-zero input never affects the result. -/
theorem congr {f g : α → ℝ} (h : ∀ a, 0 < m.wt a → f a = g a) :
    m.avg f = m.avg g := by
  refine Finset.sum_congr rfl fun a _ ↦ ?_
  rcases (m.nonneg a).eq_or_lt with ha | ha
  · rw [← ha, zero_mul, zero_mul]
  · rw [h a ha]

/-- An inequality holding on the support gives an inequality of averages. -/
theorem mono {f g : α → ℝ} (h : ∀ a, 0 < m.wt a → f a ≤ g a) :
    m.avg f ≤ m.avg g := by
  refine Finset.sum_le_sum fun a _ ↦ ?_
  rcases (m.nonneg a).eq_or_lt with ha | ha
  · rw [← ha, zero_mul, zero_mul]
  · exact mul_le_mul_of_nonneg_left (h a ha) ha.le

/-- Average of a constant. -/
@[simp] theorem avg_const (c : ℝ) : m.avg (fun _ ↦ c) = c := by
  rw [avg, ← Finset.sum_mul, total, one_mul]

/-- Average of a sum. -/
theorem avg_add (f g : α → ℝ) :
    m.avg (fun a ↦ f a + g a) = m.avg f + m.avg g := by
  simp only [avg, mul_add, Finset.sum_add_distrib]

/-- Average of a difference. -/
theorem avg_sub (f g : α → ℝ) :
    m.avg (fun a ↦ f a - g a) = m.avg f - m.avg g := by
  simp only [avg, mul_sub, Finset.sum_sub_distrib]

/-- Extract a scalar from a mean. -/
theorem avg_mul (f : α → ℝ) (c : ℝ) : m.avg (fun a ↦ f a * c) = m.avg f * c := by
  simp only [avg, Finset.sum_mul, mul_assoc]

/-- Extract a scalar from a mean. -/
theorem mul_avg (f : α → ℝ) (c : ℝ) : m.avg (fun a ↦ c * f a) = c * m.avg f := by
  simp only [avg, Finset.mul_sum, mul_left_comm c]

/-- Exchange two finite averages. -/
theorem avg_comm (p : Mass β) (f : α → β → ℝ) :
    m.avg (fun a ↦ p.avg (f a)) = p.avg (fun b ↦ m.avg (fun a ↦ f a b)) := by
  simp only [avg, Finset.mul_sum, mul_left_comm (m.wt _)]
  exact Finset.sum_comm

/-- Exchange a finite sum and an average. -/
theorem avg_sum {ι : Type*} (s : Finset ι) (f : α → ι → ℝ) :
    m.avg (fun a ↦ ∑ i ∈ s, f a i) = ∑ i ∈ s, m.avg (fun a ↦ f a i) := by
  simp only [avg, Finset.mul_sum]
  exact Finset.sum_comm

/-- Mean of a nonnegative function is nonnegative. -/
theorem avg_nonneg {f : α → ℝ} (h : ∀ a, 0 ≤ f a) : 0 ≤ m.avg f :=
  Finset.sum_nonneg fun a _ ↦ mul_nonneg (m.nonneg a) (h a)

/-- Mean square dominates square of mean. -/
theorem sq_avg (f : α → ℝ) : m.avg f ^ 2 ≤ m.avg fun a ↦ f a ^ 2 := by
  have h := m.avg_nonneg (f := fun a ↦ f a ^ 2 - 2 * m.avg f * f a + m.avg f ^ 2)
    (fun a ↦ by nlinarith [sq_nonneg (f a - m.avg f)])
  rw [avg_add, avg_sub, mul_avg, avg_const] at h
  nlinarith

/-- Uniform probability on a nonempty finite set. -/
def uniform (α : Type*) [Fintype α] [Nonempty α] : Mass α where
  wt := fun _ ↦ (Fintype.card α : ℝ)⁻¹
  nonneg _ := by positivity
  total := by
    rw [Finset.sum_const, Finset.card_univ, nsmul_eq_mul, mul_inv_cancel₀]
    positivity

/-- Distribution of an independent sample with replacement. -/
def sample (r : ℕ) : Mass (Fin r → α) where
  wt := fun a ↦ ∏ i, m.wt (a i)
  nonneg a := Finset.prod_nonneg fun _ _ ↦ m.nonneg _
  total := by rw [← Fintype.sum_pow, total, one_pow]

/-- The sampled product has mean the product of the means. -/
theorem avg_sample {r : ℕ} (f : Fin r → α → ℝ) :
    (m.sample r).avg (fun a ↦ ∏ i, f i (a i)) = ∏ i, m.avg (f i) := by
  simp only [sample, avg, ← Finset.prod_mul_distrib]
  exact (Fintype.prod_sum (κ := fun _ : Fin r ↦ α) (fun i a ↦ m.wt a * f i a)).symm

/-- The same observation on each draw. -/
theorem avg_pow (r : ℕ) (f : α → ℝ) :
    (m.sample r).avg (fun a ↦ ∏ i, f (a i)) = m.avg f ^ r := by
  simpa using m.avg_sample (r := r) (fun _ ↦ f)

end Mass

end TopologyByExample.Forcing.CaptureSmall
