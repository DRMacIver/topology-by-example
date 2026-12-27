/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Slices.FiniteT0.BundlePart03
public import Mathlib.Data.Nat.ModEq

/-!
# Gathering evenly spaced bits by modular reduction

A bit at position `i(m+2)` contributes `2^i` modulo `2^(m+1) - 1`.
The extra bit in the modulus keeps the result below the modulus even
if all m positions are set.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

namespace TopologyByExample.FinitePoset.MapSearch

namespace Arc

/-- Lowest bits of the first k blocks of width m+2. -/
def anchors (m : ℕ) : ℕ → ℕ
  | 0 => 0
  | k + 1 => Nat.lor (anchors m k) (Nat.shiftLeft 1 (Nat.mul k (Nat.add m 2)))

theorem masked_lt (m x k : ℕ) : x &&& anchors m k < 2 ^ (k * (m + 2)) := by
  induction k with
  | zero => simp [anchors]
  | succ k ih =>
    refine Nat.lt_pow_two_of_testBit _ fun i hi ↦ ?_
    have h : k * (m + 2) < i := by rw [Nat.succ_mul] at hi; omega
    change (x &&& (anchors m k ||| 1 <<< (k * (m + 2)))).testBit i = _
    rw [Nat.and_or_distrib_left, Nat.testBit_or, Nat.testBit_lt_two_pow
      (ih.trans_le (Nat.pow_le_pow_right Nat.zero_lt_two h.le)), Nat.testBit_and,
      Nat.one_shiftLeft, Nat.testBit_two_pow_of_ne h.ne, Bool.and_false, Bool.false_or]

theorem masked_succ (m x k : ℕ) : x &&& anchors m (k + 1) =
    (x &&& anchors m k) + if x.testBit (k * (m + 2)) then 2 ^ (k * (m + 2)) else 0 := by
  change x &&& (anchors m k ||| 1 <<< (k * (m + 2))) = _
  have e (i : ℕ) : x &&& 2 ^ i = if x.testBit i then 2 ^ i else 0 := by
    apply Nat.eq_of_testBit_eq
    intro j
    by_cases h : i = j
    · subst j
      cases hx : x.testBit i <;> simp [Nat.testBit_and, hx]
    split <;> simp [Nat.testBit_and, Nat.testBit_two_pow_of_ne h]
  rw [Nat.and_or_distrib_left, Nat.one_shiftLeft, e]
  split
  · exact Nat.or_two_pow_eq_add_of_lt (masked_lt _ _ _)
  simp

private theorem residue (m k : ℕ) :
    2 ^ (k * (m + 2)) ≡ 2 ^ k [MOD full (m + 1)] := by
  have h : 2 ^ (m + 1) ≡ 1 [MOD full (m + 1)] := by
    have ha : 2 ^ (m + 1) = 1 + full (m + 1) := by
      change 2 ^ (m + 1) = 1 + (2 ^ (m + 1) - 1)
      have := Nat.two_pow_pos (m + 1)
      omega
    rw [ha]
    exact Nat.add_mod_right _ _
  rw [show k * (m + 2) = (m + 1) * k + k by ring, pow_add, pow_mul]
  simpa using (h.pow k).mul_right (2 ^ k)

/-- Gather the first k selected bits. -/
def gather (m x k : ℕ) : ℕ :=
  Nat.mod (Nat.land x (anchors m k)) (full (Nat.add m 1))

theorem gather_spec (m x : ℕ) {k : ℕ} (hk : k ≤ m) :
    gather m x k < 2 ^ k ∧ ∀ i < k, (gather m x k).testBit i = x.testBit (i * (m + 2)) := by
  induction k with
  | zero =>
    change (x &&& 0) % full (m + 1) < 2 ^ 0 ∧ _
    simp
  | succ k ih =>
    obtain ⟨hb, he⟩ := ih (by omega)
    let b := if x.testBit (k * (m + 2)) then 1 else 0
    have ha : 2 ^ k * b + gather m x k < 2 ^ (k + 1) := by
      rw [pow_succ]
      unfold b
      split <;> simp only [mul_one, mul_zero] <;> omega
    have hh : 2 ^ (k + 1) ≤ full (m + 1) := by
      change 2 ^ (k + 1) ≤ 2 ^ (m + 1) - 1
      rw [pow_succ 2 m]
      have := Nat.pow_le_pow_right Nat.zero_lt_two hk
      have := Nat.two_pow_pos m
      omega
    have h : gather m x (k + 1) = 2 ^ k * b + gather m x k := by
      have hc : x &&& anchors m (k + 1) ≡ 2 ^ k * b + gather m x k
          [MOD full (m + 1)] := by
        rw [masked_succ, add_comm (x &&& anchors m k)]
        have his := (residue m k).mul_right b
        have hs : x &&& anchors m k ≡ gather m x k [MOD full (m + 1)] :=
          (Nat.mod_mod _ _).symm
        have he' : (if x.testBit (k * (m + 2)) then 2 ^ (k * (m + 2)) else 0) =
            2 ^ (k * (m + 2)) * b := by unfold b; split <;> simp
        rw [he']
        exact his.add hs
      exact (show _ % _ = _ % _ from hc).trans (Nat.mod_eq_of_lt (ha.trans_le hh))
    rw [h]
    refine ⟨ha, fun i hi ↦ ?_⟩
    rw [Nat.testBit_two_pow_mul_add _ hb]
    split
    · exact he i ‹_›
    have e : i = k := by omega
    subst i
    rw [Nat.sub_self]
    unfold b
    cases h : x.testBit (k * (m + 2)) <;> rfl

end Arc

end TopologyByExample.FinitePoset.MapSearch
