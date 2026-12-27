/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Order.Lattice.Nat
public import Mathlib.Order.Monotone.Basic
public import Mathlib.Order.ConditionallyCompleteLattice.Basic

/-!
# Counting oscillations between increasing sequences

Two alternating jumps add one crossing from weakly below to strictly above. This elementary
calculation will apply to every pair of coordinates of two finite tuples.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open Set

namespace TopologyByExample.TodorcevicPairs

/-- The number of upward crossings through the index n, including one at the last step. -/
def crossings (f g : ℕ → ℕ) : ℕ → ℕ
  | 0 => 0
  | n + 1 => crossings f g n + if f n ≤ g n ∧ g (n + 1) < f (n + 1) then 1 else 0

/-- Total oscillation for a pair of sequences with finitely many upward crossings. -/
noncomputable def oscillation (f g : ℕ → ℕ) : ℕ := sSup (range (crossings f g))

namespace crossings

variable {f f' g g' : ℕ → ℕ} {r l t : ℕ}

theorem mono (f g : ℕ → ℕ) : Monotone (crossings f g) := by
  apply monotone_nat_of_le_succ
  intro n
  rw [crossings]
  exact Nat.le_add_right _ _

/-- All values up through the last index determine the count. -/
theorem congr (hf : ∀ k ≤ r, f k = f' k) (hg : ∀ k ≤ r, g k = g' k) :
    crossings f g r = crossings f' g' r := by
  induction r with
  | zero => rfl
  | succ r ih =>
    rw [crossings, crossings,
      ih (fun k hk ↦ hf k (Nat.le_succ_of_le hk)) (fun k hk ↦ hg k (Nat.le_succ_of_le hk)),
      hf r (Nat.le_succ _), hg r (Nat.le_succ _), hf _ le_rfl, hg _ le_rfl]

private theorem constant (h : r ≤ t)
    (hn : ∀ k, r ≤ k → k < t → ¬ (f k ≤ g k ∧ g (k + 1) < f (k + 1))) :
    crossings f g t = crossings f g r := by
  induction t, h using Nat.le_induction with
  | base => rfl
  | succ t ht ih =>
    rw [crossings, ite_eq_right (hn t ht (Nat.lt_succ_self _)), Nat.add_zero]
    exact ih fun k hk hkt ↦ hn k hk (hkt.trans (Nat.lt_succ_self _))

/-- A jump above the left sequence at r+1, followed by a jump back at l+1, adds one crossing. -/
theorem cycle (hf : Monotone f) (hg : Monotone g) (hr : r < l) (hl : l < t)
    (h₁ : f l < g (r + 1)) (h₂ : g t < f (l + 1)) :
    crossings f g t = crossings f g r + 1 := by
  have h₃ : f l ≤ g l ∧ g (l + 1) < f (l + 1) :=
    ⟨h₁.le.trans (hg hr), (hg hl).trans_lt h₂⟩
  have h₄ : crossings f g l = crossings f g r := by
    refine constant hr.le fun k hk hkl hc ↦ hc.2.not_ge ?_
    exact (hf hkl).trans (h₁.le.trans (hg (Nat.succ_le_succ hk)))
  have h₅ : crossings f g t = crossings f g (l + 1) := by
    refine constant hl fun k hk hkt hc ↦ hc.1.not_gt ?_
    exact (hg hkt.le).trans_lt (h₂.trans_le (hf hk))
  rw [h₅, crossings, ite_eq_left h₃, h₄]

/-- Once the first sequence remains below the second, the crossing count has stabilised. -/
theorem terminal (h : ∀ k, r < k → f k ≤ g k) :
    oscillation f g = crossings f g r := by
  apply IsGreatest.csSup_eq
  refine ⟨mem_range_self r, ?_⟩
  rintro _ ⟨k, rfl⟩
  rcases le_total k r with hk | hk
  · exact mono _ _ hk
  · exact (constant hk fun j hj _ hc ↦ hc.2.not_ge (h _ (Nat.lt_succ_of_le hj))).le

end crossings

end TopologyByExample.TodorcevicPairs
