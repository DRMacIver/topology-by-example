/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import Mathlib.Data.Nat.Init
import Mathlib.Tactic

/-!
# A uniformly recurrent sequence with independent return times

The words `B n` are defined by `B 0 = 0` and `B (n + 1) = (B n)^(n + 2) (1 B n)^(n + 1)`. Each is
an initial segment of the next one, so they define an infinite binary sequence. Every initial
segment of the sequence recurs with bounded gaps, and for each initial segment and each `e` there
are two pairs of occurrences whose distances differ by exactly `e`. The construction is a variant
of the one of Chacon's transformation.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

namespace TopologyByExample.OpenProblems.Resolved.RankOneWord

/-- The length of the word `B n`. -/
private def h : ℕ → ℕ
  | 0 => 1
  | n + 1 => (2 * n + 3) * h n + (n + 1)

/-- The words, as functions of the position. -/
private def B : ℕ → ℕ → Bool
  | 0, _ => false
  | n + 1, k =>
    if k < (n + 2) * h n then B n (k % h n)
    else if (k - (n + 2) * h n) % (h n + 1) = 0 then true
    else B n ((k - (n + 2) * h n) % (h n + 1) - 1)

/-- The infinite sequence. -/
public def word (k : ℕ) : Bool := B k k

private theorem h_succ (n : ℕ) : h (n + 1) = (2 * n + 3) * h n + (n + 1) := rfl

private theorem lt_h (n : ℕ) : n < h n := by
  induction n with
  | zero => exact Nat.one_pos
  | succ n ih => rw [h_succ]; nlinarith

private theorem h_mono : Monotone h := monotone_nat_of_le_succ fun n ↦ by
  rw [h_succ]; nlinarith

private theorem B_succ {n k : ℕ} (hk : k < h n) : B (n + 1) k = B n k := by
  have : k < (n + 2) * h n := by nlinarith
  simp only [B, this, ite_true, Nat.mod_eq_of_lt hk]

private theorem B_eq {n m k : ℕ} (hnm : n ≤ m) (hk : k < h n) : B m k = B n k := by
  induction m, hnm using Nat.le_induction with
  | base => rfl
  | succ m hm ih => rw [B_succ (hk.trans_le (h_mono hm)), ih]

private theorem word_eq {n k : ℕ} (hk : k < h n) : word k = B n k := by
  unfold word
  rcases le_total k n with h | h
  · exact (B_eq h (lt_h k)).symm
  · exact B_eq h hk

/-- The starting positions of the copies of `B n` in `B (n + 1)`. -/
private def st (n j : ℕ) : ℕ := j * h n + (j - (n + 1))

private theorem st_succ_le (n j : ℕ) : st n (j + 1) ≤ st n j + h n + 1 := by
  unfold st; rw [add_mul]; omega

private theorem st_last (n : ℕ) : st n (2 * n + 2) + h n = h (n + 1) := by
  rw [h_succ, st, show 2 * n + 2 - (n + 1) = n + 1 by omega]; ring

private theorem st_mono (n : ℕ) : Monotone (st n) := monotone_nat_of_le_succ fun j ↦ by
  unfold st; rw [add_mul]; omega

/-- There is a copy of `B n` at `st n j`. -/
private theorem word_st {n j k : ℕ} (hj : j ≤ 2 * n + 2) (hk : k < h n) :
    word (st n j + k) = word k := by
  have h1 : st n j + k < h (n + 1) := by
    have := st_mono n hj
    have := st_last n
    omega
  rw [word_eq h1, word_eq hk]
  rcases le_or_gt j (n + 1) with h2 | h2
  · have h3 : st n j + k = j * h n + k := by unfold st; omega
    have h4 : j * h n + k < (n + 2) * h n := by nlinarith
    rw [h3]
    have h5 : (j * h n + k) % h n = k := by
      rw [Nat.mul_comm, Nat.mul_add_mod, Nat.mod_eq_of_lt hk]
    simp only [B, h4, ite_true, h5]
  · obtain ⟨i, rfl⟩ := Nat.exists_eq_add_of_le h2
    have h3 : st n (n + 1 + 1 + i) + k = (n + 2) * h n + ((h n + 1) * i + (k + 1)) := by
      unfold st
      rw [show n + 1 + 1 + i - (n + 1) = i + 1 by omega]
      ring
    have h4 : ((h n + 1) * i + (k + 1)) % (h n + 1) = k + 1 := by
      rw [Nat.mul_add_mod, Nat.mod_eq_of_lt (by omega)]
    rw [h3]
    simp only [B, Nat.not_lt.2 (Nat.le_add_right _ _), ite_false, Nat.add_sub_cancel_left, h4,
      Nat.succ_ne_zero, Nat.add_sub_cancel]

/-- The copies of `B n` in `B N` have gaps of length at most one. -/
private theorem gaps (n N : ℕ) (hN : n ≤ N) : ∀ p, p + h n ≤ h N →
    ∃ q, p ≤ q ∧ q ≤ p + h n ∧ q + h n ≤ h N ∧ ∀ k < h n, word (q + k) = word k := by
  induction N, hN using Nat.le_induction with
  | base => exact fun p hp ↦ ⟨0, by omega, by omega, by omega, fun k _ ↦ by rw [Nat.zero_add]⟩
  | succ N hN ih =>
    have hnN := h_mono hN
    have key : ∀ j ≤ 2 * N + 2, ∀ p, p + h n ≤ st N j + h N → ∃ q, p ≤ q ∧ q ≤ p + h n ∧
        q + h n ≤ st N j + h N ∧ ∀ k < h n, word (q + k) = word k := by
      intro j
      induction j with
      | zero =>
        intro _ p hp
        have h0 : st N 0 = 0 := by simp [st]
        rw [h0, Nat.zero_add] at hp ⊢
        exact ih p hp
      | succ j ihj =>
        intro hj p hp
        by_cases h1 : p + h n ≤ st N j + h N
        · obtain ⟨q, h2, h3, h4, h5⟩ := ihj (by omega) p h1
          exact ⟨q, h2, h3, h4.trans (Nat.add_le_add_right (st_mono N j.le_succ) _), h5⟩
        have h2 := st_succ_le N j
        by_cases h3 : p ≤ st N (j + 1)
        · exact ⟨st N (j + 1), h3, by omega, by omega,
            fun k hk ↦ word_st hj (hk.trans_le hnN)⟩
        · obtain ⟨q, h4, h5, h6, h7⟩ := ih (p - st N (j + 1)) (by omega)
          refine ⟨st N (j + 1) + q, by omega, by omega, by omega, fun k hk ↦ ?_⟩
          rw [Nat.add_assoc, word_st hj (by omega), h7 k hk]
    intro p hp
    have := key _ le_rfl p (by rw [st_last]; exact hp)
    rwa [st_last] at this

/-- Every initial segment recurs with bounded gaps. -/
public theorem recurrent (L : ℕ) : ∃ G, ∀ p, ∃ q, p ≤ q ∧ q ≤ p + G ∧
    ∀ k < L, word (q + k) = word k := by
  refine ⟨h L, fun p ↦ ?_⟩
  have hN : p + h L < h (p + h L) := lt_h _
  have hL : L ≤ p + h L := (lt_h L).le.trans (Nat.le_add_left _ _)
  obtain ⟨q, h1, h2, -, h3⟩ := gaps L _ hL p hN.le
  exact ⟨q, h1, h2, fun k hk ↦ h3 k (hk.trans (lt_h L))⟩

/-- Two pairs of occurrences of an initial segment whose distances differ by `e`. -/
public theorem independent (L e : ℕ) : ∃ p r p', ∀ k < L, word (p + k) = word k ∧
    word (p + r + k) = word k ∧ word (p' + k) = word k ∧ word (p' + (r + e) + k) = word k := by
  set n := L + e
  have hL {k : ℕ} (hk : k < L) : k < h n := hk.trans_le ((Nat.le_add_right L e).trans (lt_h n).le)
  have he : e ≤ n := Nat.le_add_left _ _
  refine ⟨st n 0, st n (n + 1), st n e, fun k hk ↦ ⟨word_st (by omega) (hL hk), ?_,
    word_st (by omega) (hL hk), ?_⟩⟩
  · have h0 : st n 0 = 0 := by simp [st]
    rw [h0, Nat.zero_add]
    exact word_st (by omega) (hL hk)
  · have h1 : st n e + (st n (n + 1) + e) = st n (e + (n + 1)) := by
      unfold st
      rw [show e - (n + 1) = 0 by omega, show e + (n + 1) - (n + 1) = e by omega, Nat.sub_self]
      ring
    rw [h1]
    exact word_st (by omega) (hL hk)

public theorem word_zero : word 0 = false := by unfold word B; rfl

public theorem word_two : word 2 = true := by decide

end TopologyByExample.OpenProblems.Resolved.RankOneWord
