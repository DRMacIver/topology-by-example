/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Signs.Certificates.Code
public import TopologyByExample.Forcing.Capture.Signs.Polynomials.Cylinder
public import TopologyByExample.Forcing.Capture.Signs.Certificates.Energy
import Mathlib.Tactic.Positivity

/-!
# Parity observations for a finite certificate

A sample of rows has a parity, which is itself in the book. Every character
of the column space is multiplicative over samples. The common energy
therefore controls correlation with all such characters and, by expansion,
all prescriptions of column signs.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing.CaptureSmall

open Walsh

namespace Code

variable {α ι : Type*} [DecidableEq ι] {u : Code α ι} {q d j r : ℕ}

/-- A row word read as a point of the cube. -/
def word (A : Finset ι) (i : ι) : Bool := decide (i ∈ A)

theorem fits_eq (S A : Finset ι) (a : α) :
    bit (u.Fits S A a) = mask S id (word A) (word (u.row a)) := by
  unfold Fits mask word
  refine congrArg bit (propext (forall_congr' fun i ↦ forall_congr' fun _ ↦ ?_))
  rw [Bool.eq_iff_iff, decide_eq_true_eq, decide_eq_true_eq, id_eq]

namespace Good

theorem parity (h : u.Good q d j) (a : Fin r → α) (s : Finset (Fin r)) :
    ∃ B : u.book, ∀ i, sign (word B i) = ∏ k ∈ s, sign (word (u.row (a k)) i) := by
  induction s using Finset.induction_on with
  | empty => exact ⟨⟨∅, h.zero⟩, by simp [word, sign]⟩
  | @insert k s hk ih =>
    obtain ⟨B, hB⟩ := ih
    obtain ⟨C, hC, hc⟩ := h.add _ (h.mem (a k)) _ B.property
    refine ⟨⟨C, hC⟩, fun i ↦ ?_⟩
    rw [Finset.prod_insert hk, ← hB]
    by_cases ha : i ∈ u.row (a k) <;> by_cases hb : i ∈ B.val <;>
      simp [word, sign, hc, ha, hb]

/-- The product of the sample in the group of row words. -/
def observe (h : u.Good q d j) (r : ℕ) (a : Fin r → α) : u.book :=
  (h.parity a Finset.univ).choose

theorem char_observe (h : u.Good q d j) (A : Finset ι) (a : Fin r → α) :
    Mass.onSample (fun i ↦ char A (word (u.row i))) a = char A (word (h.observe r a)) := by
  unfold Mass.onSample char
  rw [Finset.prod_comm]
  exact Finset.prod_congr rfl fun i _ ↦ ((h.parity a Finset.univ).choose_spec i).symm

variable [Fintype α] (m : Mass α) {f : α → ℝ} {η : ℝ}

theorem char_bound (h : u.Good q d j) (hη : 0 ≤ η)
    (hf : m.energy (h.observe r) f < η ^ (r * 2)) (A : Finset ι) :
    |m.avg (fun a ↦ f a * char A (word (u.row a)))| ≤ η := by
  have hg (a b : Fin r → α) (he : h.observe r a = h.observe r b) :
      Mass.onSample (fun i ↦ char A (word (u.row i))) a *
      Mass.onSample (fun i ↦ char A (word (u.row i))) b = 1 := by
    rw [h.char_observe, h.char_observe, he, char_sq]
  have ht := (m.power_le_energy _ f _ hg).trans_lt hf
  by_contra! hc
  have hh := pow_le_pow_left₀ hη hc.le (r * 2)
  rw [← abs_pow, abs_of_nonneg (by rw [pow_mul]; positivity)] at hh
  exact ht.not_ge hh

theorem fits_bound [Finite ι] (h : u.Good q d j) (hη : 0 ≤ η)
    (hf : m.energy (h.observe r) f < η ^ (r * 2)) (S A : Finset ι) :
    |m.avg (fun a ↦ f a * bit (u.Fits S A a))| ≤ η := by
  let := Fintype.ofFinite ι
  let g := mask S id (word A)
  have he (a : α) : f a * bit (u.Fits S A a) =
      ∑ T, coeff g T * (f a * char T (word (u.row a))) := by
    rw [fits_eq, ← expand (mask S id (word A)) (word (u.row a)), Finset.mul_sum]
    exact Finset.sum_congr rfl fun T _ ↦ mul_left_comm _ _ _
  simp_rw [he, Mass.avg_sum, Mass.mul_avg]
  refine (Finset.abs_sum_le_sum_abs _ _).trans ?_
  have hn := mul_le_mul_of_nonneg_right (limited_mask S id (word A)).cost hη
  rw [one_mul, Finset.sum_mul] at hn
  refine le_trans (Finset.sum_le_sum fun T _ ↦ ?_) hn
  rw [abs_mul]
  exact mul_le_mul_of_nonneg_left (h.char_bound m hη hf T) (abs_nonneg _)

end Good

end Code

end TopologyByExample.Forcing.CaptureSmall
