/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ConnectedCuts.Sparse
import Mathlib.Data.Nat.Log
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity

/-!
# Forcing a digit on a prescribed interval of scales

When two integers differ by less than half the modulus, at least one
stays away from the multiples of the modulus by half their distance.
Allowing a smaller perturbation therefore still forces an exponent in
the desired gap.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.ConnectedCuts.Dyadic

/-- A power of two a little larger than the prescribed positive sum. -/
theorem exists_scale {T : ℤ} (ht : 0 < T) :
    ∃ l : ℕ, 4 * T ≤ 2 ^ l ∧ 2 ^ l ≤ 8 * T := by
  let n := Nat.log 2 T.toNat
  have hn : 2 ^ n ≤ T.toNat := Nat.pow_log_le_self _ (by omega)
  have hu : T.toNat < 2 ^ (n + 1) := Nat.lt_pow_succ_log_self (by decide) _
  rw [pow_succ] at hu
  have hl : (2 : ℤ) ^ n ≤ T := by
    have h : (2 : ℤ) ^ n ≤ (T.toNat : ℤ) := by exact_mod_cast hn
    omega
  have hh : T < (2 : ℤ) ^ n * 2 := by
    have h : (T.toNat : ℤ) < (2 : ℤ) ^ n * 2 := by exact_mod_cast hu
    omega
  refine ⟨n + 3, ?_⟩
  rw [pow_add]
  constructor <;> linarith

/-- At least one of two choices is far from every multiple of the modulus. -/
theorem far_alternative {A W P : ℤ} (z : ℤ) (hl : 2 * A < W) (hu : 2 * W ≤ P)
    (hp : 0 < P) :
    (∀ j : ℤ, A < |z - j * P|) ∨ ∀ j : ℤ, A < |z + W - j * P| := by
  by_contra! h
  obtain ⟨⟨i, hi⟩, j, hj⟩ := h
  obtain ⟨hi₀, hi₁⟩ := abs_le.mp hi
  obtain ⟨hj₀, hj₁⟩ := abs_le.mp hj
  rcases le_or_gt j i with he | he
  · linarith [mul_le_mul_of_nonneg_right he hp.le]
  · have h' : i + 1 ≤ j := by omega
    linarith [mul_le_mul_of_nonneg_right h' hp.le]

/-- Perturbing by at most the remaining total weight still forces a digit. -/
theorem next_digit {z T u : ℤ} {K l B : ℕ} {E : Finset ℕ}
    (hfar : ∀ j : ℤ, K * (2 : ℤ) ^ l + T < |z - j * 2 ^ B|)
    (hu : 0 ≤ u) (ht : u ≤ T) (hg : Gaps K (z + u) E) :
    (E.filter (· < l)).card < (E.filter (· < B)).card := by
  have hd : ¬ Disjoint E (Finset.Ico l B) := by
    intro h
    obtain ⟨j, hj⟩ := hg _ _ h
    obtain ⟨h₁, h₂⟩ := abs_le.mp hj
    exact (hfar j).not_ge (abs_le.mpr ⟨by linarith, by linarith⟩)
  obtain ⟨i, hi, hi'⟩ := Finset.not_disjoint_iff.mp hd
  obtain ⟨hil, hib⟩ := Finset.mem_Ico.mp hi'
  apply Finset.card_lt_card
  refine ⟨?_, fun hs ↦ ?_⟩
  · intro e he
    obtain ⟨hm, hlt⟩ := Finset.mem_filter.mp he
    exact Finset.mem_filter.mpr ⟨hm, hlt.trans_le (hil.trans hib.le)⟩
  · exact hil.not_gt (Finset.mem_filter.mp (hs (Finset.mem_filter.mpr ⟨hi, hib⟩))).2

end TopologyByExample.ConnectedCuts.Dyadic
