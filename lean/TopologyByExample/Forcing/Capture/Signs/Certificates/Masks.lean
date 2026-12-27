/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Signs.Certificates.Condition
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-!
# Prescribing finitely many column signs

If all nonempty sums of the prescribed columns have small correlation with a function,
restricting the function to the prescribed part of the table multiplies its mean by
the expected factor, up to the same error.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing.CaptureSmall

namespace Table

variable {α G ι : Type*} [Fintype α] [AddCommGroup G]
  (T : Table G) (m : Mass α) (g : α → G) (x : ι → G) (e : ι → ℝ)

/-- A letter gives the desired answer at each specified column. -/
def Meets (s : Finset ι) (a : G) : Prop := ∀ i ∈ s, T.val (x i) a = e i

@[simp] theorem meets_empty (a : G) : T.Meets x e ∅ a := by simp [Meets]

theorem meets_insert [DecidableEq ι] (s : Finset ι) (i : ι) (a : G) :
    T.Meets x e (insert i s) a ↔ T.val (x i) a = e i ∧ T.Meets x e s a := by
  simp [Meets]

private theorem mask_insert [DecidableEq ι] (s : Finset ι) (i : ι)
    (he : e i = 1 ∨ e i = -1) (a : G) :
    bit (T.Meets x e (insert i s) a) =
      (1 + T.val (x i) a * e i) * (1 / 2) * bit (T.Meets x e s a) := by
  rw [T.meets_insert]
  rcases he with h | h <;> rcases T.sign (x i) a with ha | ha <;>
    simp [ha, h] <;> norm_num

private theorem avg_insert [DecidableEq ι] (s : Finset ι) (i : ι)
    (he : e i = 1 ∨ e i = -1) (f : α → ℝ) :
    m.avg (fun a ↦ f a * bit (T.Meets x e (insert i s) (g a))) =
      (m.avg (fun a ↦ f a * bit (T.Meets x e s (g a))) +
        e i * m.avg (fun a ↦ f a * T.val (x i) (g a) * bit (T.Meets x e s (g a)))) * (1 / 2) := by
  rw [← Mass.mul_avg, ← Mass.avg_add, ← Mass.avg_mul]
  refine m.congr fun a _ ↦ ?_
  rw [T.mask_insert _ _ _ _ he]
  ring

/-- Bound all the finite restrictions by one error. -/
theorem avg_mask [DecidableEq ι] {s : Finset ι} (he : ∀ i ∈ s, e i = 1 ∨ e i = -1)
    (f : α → ℝ) (b δ : ℝ) (hc : ∀ A ⊆ s,
      |m.avg (fun a ↦ f a * T.val (∑ i ∈ A, x i) (g a)) - if A = ∅ then b else 0| ≤ δ) :
    |m.avg (fun a ↦ f a * bit (T.Meets x e s (g a))) - b / 2 ^ s.card| ≤ δ := by
  induction s using Finset.induction_on generalizing f b with
  | empty => simpa using hc ∅ (by simp)
  | @insert i s hi ih =>
    have he' := fun j (hj : j ∈ s) ↦ he j (Finset.mem_insert_of_mem hj)
    have h₁ := ih he' f b fun A hA ↦ hc A (hA.trans (Finset.subset_insert _ _))
    have h₂ := ih he' (fun a ↦ f a * T.val (x i) (g a)) 0 (by
      intro A hA
      have hh := hc (insert i A) (Finset.insert_subset_insert i hA)
      rw [Finset.sum_insert (fun h ↦ hi (hA h))] at hh
      simpa [add, mul_assoc] using hh)
    rw [zero_div, sub_zero] at h₂
    have hei := he i (Finset.mem_insert_self ..)
    rw [T.avg_insert m g _ _ s i hei, Finset.card_insert_of_notMem hi, pow_succ,
      div_mul_eq_div_div]
    rw [abs_le] at h₁ h₂ ⊢
    rcases hei with h | h <;> rw [h] <;> constructor <;> linarith

/-- The probability that the requested columns all have prescribed signs. -/
theorem avg_meets {s : Finset ι} (he : ∀ i ∈ s, e i = 1 ∨ e i = -1)
    {E : Finset G} {δ : ℝ} (hδ : 0 ≤ δ) (hq : T.Quiet m g E δ)
    (hx : ∀ A ⊆ s, A.Nonempty → (∑ i ∈ A, x i) ∉ E) :
    |m.avg (fun a ↦ bit (T.Meets x e s (g a))) - 1 / 2 ^ s.card| ≤ δ := by
  classical
  have hc (A : Finset ι) (hA : A ⊆ s) :
      |m.avg (fun a ↦ 1 * T.val (∑ i ∈ A, x i) (g a)) - if A = ∅ then 1 else 0| ≤ δ := by
    rcases A.eq_empty_or_nonempty with rfl | h
    · simpa using hδ
    simpa [h.ne_empty, bias] using hq _ (hx A hA h)
  simpa using T.avg_mask m g x e he _ _ _ hc

end Table

end TopologyByExample.Forcing.CaptureSmall
