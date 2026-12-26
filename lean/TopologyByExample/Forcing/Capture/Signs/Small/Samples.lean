/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Signs.Small.Couple
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Intersections among independent samples

If an observation seldom shares a variable with a fixed other observation, two samples
usually have an isolated member. We still obtain a useful bound when we couple the samples
over a finite common observation.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing.CaptureSmall

namespace Mass

variable {α : Type*} [Fintype α] (m : Mass α) {r : ℕ}

theorem avg_bit (a : α) : m.avg (fun b ↦ bit (b = a)) = m.wt a := by
  rw [avg, Finset.sum_eq_single a]
  · simp
  · intro b _ hne
    simp [hne]
  · simp

theorem avg_bit_mul (a : α) (f : α → ℝ) :
    m.avg (fun b ↦ bit (b = a) * f b) = m.wt a * f a := by
  rw [avg, Finset.sum_eq_single a]
  · simp
  · intro b _ hne
    simp [hne]
  · simp

theorem prod_at (i : Fin r) (f : Fin r → ℝ) :
    (∏ j, if j = i then f j else 1) = f i := by simp

/-- Test two separate draws from a sample. -/
theorem avg_sample_mul {i j : Fin r} (hne : i ≠ j) (f g : α → ℝ) :
    (m.sample r).avg (fun a ↦ f (a i) * g (a j)) = m.avg f * m.avg g := by
  let u (k : Fin r) (a : α) :=
    (if k = i then f a else 1) * (if k = j then g a else 1)
  have hu (k : Fin r) : m.avg (u k) =
      (if k = i then m.avg f else 1) * (if k = j then m.avg g else 1) := by
    by_cases h₁ : k = i
    · subst k
      simp [u, hne]
    by_cases h₂ : k = j
    · subst k
      simp [u, h₁]
    simp [u, h₁, h₂]
  have h := m.avg_sample u
  simp_rw [hu] at h
  simp only [u, Finset.prod_mul_distrib] at h
  simpa using h

/-- Test arbitrary functions of two different draws. -/
theorem avg_sample_pair {i j : Fin r} (hne : i ≠ j) (f : α → α → ℝ) :
    (m.sample r).avg (fun a ↦ f (a i) (a j)) = m.avg (fun a ↦ m.avg (f a)) := by
  have he (a b : α) : f a b = ∑ x, bit (a = x) * f x b := by
    rw [Finset.sum_eq_single a]
    · simp
    · intro x _ hne
      simp [Ne.symm hne]
    · simp
  calc
    _ = (m.sample r).avg (fun a ↦ ∑ x, bit (a i = x) * f x (a j)) :=
      (m.sample r).congr fun a _ ↦ he _ _
    _ = _ := by
      rw [avg_sum]
      exact Finset.sum_congr rfl fun x _ ↦ by
        rw [avg_sample_mul m hne (fun y ↦ bit (y = x)) (f x), avg_bit]

variable (R : α → α → Prop)

/-- Two distinct positions in the first tuple are related. -/
def overlap (a : Fin r → α) : Prop := ∃ i j, i ≠ j ∧ R (a i) (a j)

/-- Each position in the first tuple is related to one in the second. -/
def hits (a b : Fin r → α) : Prop := ∀ i, ∃ j, R (a i) (b j)

variable {R} {c : ℝ}

/-- Probability of a union in terms of the probabilities of its events. -/
theorem avg_exists {ι : Type*} [Fintype ι] (f : α → ι → Prop)
    (hf : ∀ i, m.avg (fun a ↦ bit (f a i)) ≤ c) :
    m.avg (fun a ↦ bit (∃ i, f a i)) ≤ Fintype.card ι * c := by
  calc
    _ ≤ m.avg (fun a ↦ ∑ i, bit (f a i)) := by
      refine m.mono fun a _ ↦ ?_
      by_cases h : ∃ i, f a i
      · rw [bit_true h]
        obtain ⟨i, hi⟩ := h
        exact (bit_true hi).symm.le.trans (Finset.single_le_sum (f := fun j ↦ bit (f a j))
          (fun j _ ↦ bit_nonneg _) (Finset.mem_univ i))
      · rw [bit_false h]
        exact Finset.sum_nonneg fun _ _ ↦ bit_nonneg _
    _ ≤ ∑ _i : ι, c := by
      rw [avg_sum]
      exact Finset.sum_le_sum fun i _ ↦ hf i
    _ = _ := by simp

/-- Union bound for intersections within a tuple. -/
theorem avg_overlap (r : ℕ) (hc : 0 ≤ c)
    (hh : ∀ b, m.avg (fun a ↦ bit (R a b)) ≤ c) :
    (m.sample r).avg (fun a ↦ bit (overlap R a)) ≤ r * (r * c) := by
  unfold overlap
  have hp (i j : Fin r) :
      (m.sample r).avg (fun a ↦ bit (i ≠ j ∧ R (a i) (a j))) ≤ c := by
    by_cases h : i = j
    · simpa [h] using hc
    simp only [Ne, h, not_false_eq_true, true_and]
    rw [avg_sample_pair m (Ne.symm h) (fun b a ↦ bit (R a b))]
    exact (m.mono (g := fun _ ↦ c) fun b _ ↦ hh b).trans_eq (m.avg_const c)
  simpa using (m.sample r).avg_exists (fun a i ↦ ∃ j, i ≠ j ∧ R (a i) (a j))
    (fun i ↦ (m.sample r).avg_exists (fun a j ↦ i ≠ j ∧ R (a i) (a j)) (hp i))

/-- Given a fixed second tuple, the tests of hitting it are independent. -/
theorem avg_hits (hh : ∀ b, m.avg (fun a ↦ bit (R a b)) ≤ c)
    (b : Fin r → α) :
    (m.sample r).avg (fun a ↦ bit (hits R a b)) ≤ (r * c) ^ r := by
  let f x := bit (∃ j, R x (b j))
  have he (a : Fin r → α) : bit (hits R a b) = ∏ i, f (a i) := by
    by_cases h : hits R a b
    · rw [bit_true h]
      exact (Finset.prod_eq_one fun i _ ↦ bit_true (h i)).symm
    · rw [bit_false h]
      unfold hits at h
      obtain ⟨i, hi⟩ := not_forall.mp h
      exact (Finset.prod_eq_zero (Finset.mem_univ i) (bit_false hi)).symm
  have hf : m.avg f ≤ r * c := by
    simpa using m.avg_exists (fun a j ↦ R a (b j)) (fun j ↦ hh _)
  simp_rw [he]
  rw [avg_pow]
  exact pow_le_pow_left₀ (m.avg_nonneg fun _ ↦ bit_nonneg _) hf _

end Mass

end TopologyByExample.Forcing.CaptureSmall
