/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.SilverModelPattern

/-!
# Prefix counts for the two Silver refinements

Until the spare position the error stays fixed. The spare increases the
possible error by one, and all later assignments through the end of the
test interval introduce no further error.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the
direction of Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.OpenProblems.Resolved.Silver

open Forcing Forcing.TransitiveModel
open ZFSet (pair)

open Forcing.PartitionTight Forcing.PointKept Forcing.MeasuredModel Forcing.PartitionForcing

variable {𝒩 : Set (Set ℕ)} {W X r : Set ℕ} {g : ZFSet.{u}} {a c t : ℕ → ℕ}

private theorem count_step {i : ℕ} (h : i ∈ r ↔ i ∈ X) :
    tally r (i + 1) + tally X i = tally X (i + 1) + tally r i := by
  rw [tally_step, tally_step (S := X)]
  by_cases hi : i ∈ r
  · rw [ite_eq_left hi, ite_eq_left (h.mp hi)]
    omega
  rw [ite_eq_right hi, ite_eq_right (mt h.mpr hi), Nat.add_comm]

private theorem gap (hb : Blocks 𝒩 W g a c) (hf : Follows W X r a c t)
    (ht : ∀ n, t n ≤ t (n + 1) ∧ t (n + 1) ≤ t n + modulus n) (n : ℕ)
    (h₁ : tally X (a n) + t n ≤ tally r (a n))
    (h₂ : tally r (a n) ≤ tally X (a n) + t n + n) :
    tally X (c n) + t (n + 1) ≤ tally r (c n) ∧
    tally r (c n) ≤ tally X (c n) + t (n + 1) + (n + 1) := by
  let w := tally W (a n)
  let b := w + t (n + 1)
  have aux (i : ℕ) (hi : a n ≤ i) (hi' : i ≤ c n) :
      let j := tally W i + t n
      tally X i + min j b ≤ tally r i + w ∧
      tally r i + w ≤ tally X i + min j b + n + 1 ∧
      (j ≤ b → tally r i + w ≤ tally X i + j + n) := by
    induction i, hi using Nat.le_induction with
    | base =>
      have h := (ht n).1
      dsimp only [b, w]
      omega
    | succ i hi ih =>
      specialize ih (by omega)
      dsimp only at ih ⊢
      by_cases hw : i ∈ W
      · have hx := hf.disjoint i hw
        by_cases he : tally W i + t n = b
        · rw [tally_step (S := W), ite_eq_left hw, tally_step (S := X), ite_eq_right hx,
            tally_step (S := r)]
          split <;> omega
        have hsp : ¬ spare W a c t i := fun h ↦ he ((hb.mark_iff hi hi').mp h)
        have hr : i ∈ r ↔ tally W i + t n < b :=
          (hf.fill i hw hsp).trans (hb.mark_iff hi hi')
        rw [tally_step (S := W), ite_eq_left hw, tally_step (S := X), ite_eq_right hx,
          tally_step (S := r)]
        by_cases hj : tally W i + t n < b
        · rw [ite_eq_left (hr.mpr hj)]
          omega
        rw [ite_eq_right (mt hr.mp hj)]
        omega
      have hh := count_step (hf.fixed _ hw)
      rw [tally_step (S := W), ite_eq_right hw]
      omega
  have h := aux (c n) (hb.lt n).le le_rfl
  have hw := hb.room n
  have ht' := (ht n).2
  dsimp only [b, w] at h
  omega

/-- The contribution of the free places in the n-th test interval is the
prescribed cumulative shift plus at most n + 1. -/
theorem count (hb : Blocks 𝒩 W g a c) (hf : Follows W X r a c t) (h0 : t 0 = 0)
    (ht : ∀ n, t n ≤ t (n + 1) ∧ t (n + 1) ≤ t n + modulus n)
    (n k : ℕ) (hl : c n ≤ k) (hr : k ≤ a (n + 1)) :
    ∃ j < n + 2, tally r k = tally X k + t (n + 1) + j := by
  have e (i : ℕ) (hi : i ≤ a 0) : tally r i = tally X i := by
    induction i with
    | zero => rfl
    | succ i ih =>
      have he := count_step (hf.outside (k := i) fun j hj ↦
        ((hi.trans ((hb.mono.monotone (Nat.zero_le j)).trans hj)).not_gt
          (Nat.lt_succ_self _)).elim)
      specialize ih (by omega)
      omega
  let good (n i : ℕ) := tally X i + t (n + 1) ≤ tally r i ∧
    tally r i ≤ tally X i + t (n + 1) + (n + 1)
  have walk (n i : ℕ) (hi : c n ≤ i) (hi' : i ≤ a (n + 1)) (start : good n (c n)) :
      good n i := by
    unfold good at start ⊢
    induction i, hi using Nat.le_induction with
    | base => exact start
    | succ i hi ih =>
      specialize ih (by omega)
      have he := count_step (hf.outside (k := i) fun j hj ↦ by
        have hji := hb.mono.lt_iff_lt.mp (hj.trans_lt hi')
        rcases Nat.lt_or_eq_of_le (Nat.le_of_lt_succ hji) with h | rfl
        · exact (hb.next j).le.trans ((hb.mono.monotone h).trans ((hb.lt _).le.trans hi))
        exact hi)
      omega
  have aux (n : ℕ) : good n (c n) := by
    induction n with
    | zero =>
      apply gap hb hf ht
      all_goals
        rw [e _ le_rfl, h0]
        omega
    | succ n ih =>
      have h := walk n _ (hb.next n).le le_rfl ih
      exact gap hb hf ht _ h.1 h.2
  have h := walk n k hl hr (aux n)
  unfold good at h
  exact ⟨tally r k - (tally X k + t (n + 1)), by omega, by omega⟩

end TopologyByExample.OpenProblems.Resolved.Silver
