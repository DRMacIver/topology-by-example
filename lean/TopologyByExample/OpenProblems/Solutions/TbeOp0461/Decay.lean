/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp0461.Words
public import Mathlib.Analysis.SpecialFunctions.Pow.Real

/-!
# Decay of Thom's words under a length function

A *Thom length* on a group `H` is a function `ℓ : H → ℝ` with `0 ≤ ℓ ≤ 2`, invariant under
conjugation, subadditive, and with `ℓ ⁅g, h⁆ ≤ 2 ℓ(g) ℓ(h)`. The function `u ↦ ‖1 - u‖` on a unitary
group is the motivating example (Lemma 2.1 of A. Thom, *Convergent sequences in discrete groups*,
Canad. Math. Bull. 56 (2013)).

For a homomorphism `ρ : F₂ → H` the numbers `x n k = ℓ (ρ (thomWord n k))` satisfy
`x (n + 1) k ≤ 4 x n (k - 1) · x n k · x n (k + 1)`. Following the proof of Thom's Proposition 3.1,
smallness of one `x n₀ k₀` spreads in `k` and decays geometrically in `n`
(`spread_of_small`). We use a single two-step estimate `x (n + 2) k ≤ 2¹¹ (x n k')²` for
`|k - k'| ≤ 1` in place of Thom's separate spreading and decay estimates; the threshold becomes
`2⁻¹²` and the decay rate `1/2` per two steps.

The main result `thomLength_le` says: if `ℓ (ρ a ^ m) ≤ 2⁻¹²` for some `1 ≤ m ≤ q`, then
`ℓ (ρ (thomWord (2 j) 0)) ≤ 2⁻¹² / 2 ^ j` for every `j ≥ q`.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open FreeGroup
open scoped commutatorElement

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0461

/-- A *Thom length* on a group: values in `[0, 2]`, conjugation invariant, subadditive, and with
the commutator estimate `ℓ ⁅g, h⁆ ≤ 2 ℓ(g) ℓ(h)`. -/
structure IsThomLength {H : Type*} [Group H] (ℓ : H → ℝ) : Prop where
  /-- Lengths are nonnegative. -/
  nonneg : ∀ g, 0 ≤ ℓ g
  /-- Lengths are at most `2`. -/
  le_two : ∀ g, ℓ g ≤ 2
  /-- Lengths are invariant under conjugation. -/
  conj : ∀ g h, ℓ (g * h * g⁻¹) = ℓ h
  /-- Lengths are subadditive. -/
  mul_le : ∀ g h, ℓ (g * h) ≤ ℓ g + ℓ h
  /-- The commutator estimate. -/
  comm : ∀ g h, ℓ ⁅g, h⁆ ≤ 2 * ℓ g * ℓ h

section Real

variable {x : ℕ → ℤ → ℝ}

/-- One step of the recursion bounds `x (n + 1) j` by `16 x n k'` when `|j - k'| ≤ 1`. -/
theorem one_step (h0 : ∀ n k, 0 ≤ x n k) (h2 : ∀ n k, x n k ≤ 2)
    (hrec : ∀ n k, x (n + 1) k ≤ 4 * x n (k - 1) * x n k * x n (k + 1))
    {n : ℕ} {j k' : ℤ} (hj : |j - k'| ≤ 1) : x (n + 1) j ≤ 16 * x n k' := by
  have hr := hrec n j
  have a := h0 n (j - 1); have b := h0 n j; have c := h0 n (j + 1)
  have a' := h2 n (j - 1); have b' := h2 n j; have c' := h2 n (j + 1)
  rcases abs_le.1 hj with ⟨hl, hu⟩
  have : j = k' - 1 ∨ j = k' ∨ j = k' + 1 := by omega
  rcases this with rfl | rfl | rfl
  · simp only [sub_add_cancel] at hr c c'
    nlinarith [mul_nonneg a b, mul_le_mul_of_nonneg_left a' b]
  · nlinarith [mul_nonneg a c, mul_le_mul_of_nonneg_right a' c, mul_nonneg b c]
  · simp only [add_sub_cancel_right] at hr a a'
    nlinarith [mul_nonneg b c, mul_le_mul_of_nonneg_right b' c]

/-- Two steps of the recursion: `x (n + 2) k ≤ 2¹¹ (x n k')²` when `|k - k'| ≤ 1`. -/
theorem two_step (h0 : ∀ n k, 0 ≤ x n k) (h2 : ∀ n k, x n k ≤ 2)
    (hrec : ∀ n k, x (n + 1) k ≤ 4 * x n (k - 1) * x n k * x n (k + 1))
    {n : ℕ} {k k' : ℤ} (hk : |k - k'| ≤ 1) : x (n + 2) k ≤ 2 ^ 11 * x n k' ^ 2 := by
  have hr := hrec (n + 1) k
  have os := fun j (hj : |j - k'| ≤ 1) => one_step h0 h2 hrec (n := n) hj
  have hx := h0 n k'
  have a := h0 (n + 1) (k - 1); have b := h0 (n + 1) k; have c := h0 (n + 1) (k + 1)
  have a' := h2 (n + 1) (k - 1); have c' := h2 (n + 1) (k + 1)
  have hb := os k hk
  rcases abs_le.1 hk with ⟨hl, hu⟩
  have : k = k' - 1 ∨ k = k' ∨ k = k' + 1 := by omega
  rcases this with rfl | rfl | rfl
  · have hc := os (k' - 1 + 1) (by simp)
    -- `x (n+1) (k'-2) ≤ 2`, `x (n+1) (k'-1) ≤ 16 x`, `x (n+1) k' ≤ 16 x`
    have e1 : 4 * x (n + 1) (k' - 1 - 1) * x (n + 1) (k' - 1) ≤ 8 * (16 * x n k') := by
      nlinarith [mul_le_mul_of_nonneg_left hb a]
    nlinarith [mul_le_mul e1 hc c (by positivity)]
  · have ha := os (k - 1) (by simp)
    have e1 : 4 * x (n + 1) (k - 1) * x (n + 1) k ≤ 4 * (16 * x n k) * (16 * x n k) := by
      have := mul_le_mul ha hb b (by positivity)
      nlinarith
    nlinarith [mul_le_mul e1 c' c (by positivity)]
  · have ha := os (k' + 1 - 1) (by simp)
    have e1 : 4 * x (n + 1) (k' + 1 - 1) * x (n + 1) (k' + 1) ≤
        4 * (16 * x n k') * (16 * x n k') := by
      have := mul_le_mul ha hb b (by positivity)
      nlinarith
    nlinarith [mul_le_mul e1 c' c (by positivity)]

/-- **Spreading and decay.** If `x n₀ k₀ ≤ 2⁻¹²`, then `x (n₀ + 2 j) k ≤ 2⁻¹² / 2 ^ j` whenever
`|k - k₀| ≤ j`. -/
theorem spread_of_small (h0 : ∀ n k, 0 ≤ x n k) (h2 : ∀ n k, x n k ≤ 2)
    (hrec : ∀ n k, x (n + 1) k ≤ 4 * x n (k - 1) * x n k * x n (k + 1))
    {n₀ : ℕ} {k₀ : ℤ} (hs : x n₀ k₀ ≤ (2 ^ 12)⁻¹) :
    ∀ j : ℕ, ∀ k : ℤ, |k - k₀| ≤ j → x (n₀ + 2 * j) k ≤ (2 ^ 12)⁻¹ / 2 ^ j := by
  intro j
  induction j with
  | zero =>
    intro k hk
    have : k = k₀ := by simpa [sub_eq_zero] using hk
    subst this
    simpa using hs
  | succ j ih =>
    intro k hk
    obtain ⟨k', hk'₀, hkk'⟩ : ∃ k', |k' - k₀| ≤ j ∧ |k - k'| ≤ 1 := by
      rcases abs_le.1 hk with ⟨hl, hu⟩
      push_cast at hl hu
      by_cases h1 : k - k₀ ≤ -(j : ℤ) - 1
      · exact ⟨k + 1, abs_le.2 ⟨by omega, by omega⟩, abs_le.2 ⟨by omega, by omega⟩⟩
      · by_cases h3 : (j : ℤ) + 1 ≤ k - k₀
        · exact ⟨k - 1, abs_le.2 ⟨by omega, by omega⟩, abs_le.2 ⟨by omega, by omega⟩⟩
        · exact ⟨k, abs_le.2 ⟨by omega, by omega⟩, by simp⟩
    have hx := ih k' hk'₀
    have hx0 := h0 (n₀ + 2 * j) k'
    have hts := two_step h0 h2 hrec (n := n₀ + 2 * j) hkk'
    have hpow : (0 : ℝ) < 2 ^ j := by positivity
    have hsmall : x (n₀ + 2 * j) k' ≤ (2 ^ 12)⁻¹ := by
      refine hx.trans ?_
      rw [div_le_iff₀ hpow]
      have : (1 : ℝ) ≤ 2 ^ j := one_le_pow₀ (by norm_num)
      nlinarith
    have e : n₀ + 2 * (j + 1) = n₀ + 2 * j + 2 := by ring
    rw [e]
    calc x (n₀ + 2 * j + 2) k ≤ 2 ^ 11 * x (n₀ + 2 * j) k' ^ 2 := hts
      _ ≤ 2 ^ 11 * ((2 ^ 12)⁻¹ * x (n₀ + 2 * j) k') := by
          rw [sq]; gcongr
      _ = x (n₀ + 2 * j) k' / 2 := by ring
      _ ≤ (2 ^ 12)⁻¹ / 2 ^ j / 2 := by gcongr
      _ = (2 ^ 12)⁻¹ / 2 ^ (j + 1) := by rw [pow_succ]; ring

end Real

section Group

variable {H : Type*} [Group H] {ℓ : H → ℝ}

/-- The commutator estimate for a double commutator. -/
theorem IsThomLength.comm_comm (hℓ : IsThomLength ℓ) (g h k : H) :
    ℓ ⁅⁅g, h⁆, k⁆ ≤ 4 * ℓ g * ℓ h * ℓ k := by
  have h1 := hℓ.comm ⁅g, h⁆ k
  have h2 := hℓ.comm g h
  have := hℓ.nonneg k
  nlinarith

/-- The recursion estimate for Thom's words. -/
theorem thomLength_rec (hℓ : IsThomLength ℓ) (ρ : FreeGroup (Fin 2) →* H) (n : ℕ) (k : ℤ) :
    ℓ (ρ (thomWord (n + 1) k)) ≤ 4 * ℓ (ρ (thomWord n (k - 1))) * ℓ (ρ (thomWord n k)) *
      ℓ (ρ (thomWord n (k + 1))) := by
  rw [thomWord_succ, _root_.map_mul, _root_.map_mul, _root_.map_inv, hℓ.conj]
  simp only [commutatorElement_def, _root_.map_mul, _root_.map_inv]
  exact hℓ.comm_comm _ _ _

/-- The base words: `ℓ (ρ (thomWord 0 k)) = ℓ (ρ a ^ e(k))`. -/
theorem thomLength_zero (hℓ : IsThomLength ℓ) (ρ : FreeGroup (Fin 2) →* H) (k : ℤ) :
    ℓ (ρ (thomWord 0 k)) = ℓ (ρ (of 0) ^ baseExp k) := by
  rw [thomWord_zero, _root_.map_mul, _root_.map_mul, _root_.map_inv, hℓ.conj, _root_.map_pow]

/-- **Thom's estimate (uniform form).** If `ℓ (ρ a ^ m) ≤ 2⁻¹²` for some `1 ≤ m ≤ q`, then
`ℓ (ρ (thomWord (2 j) 0)) ≤ 2⁻¹² / 2 ^ j` for all `j ≥ q`. -/
theorem thomLength_le (hℓ : IsThomLength ℓ) (ρ : FreeGroup (Fin 2) →* H) {q m : ℕ}
    (hm1 : 1 ≤ m) (hmq : m ≤ q) (hsmall : ℓ (ρ (of 0) ^ m) ≤ (2 ^ 12)⁻¹) {j : ℕ} (hj : q ≤ j) :
    ℓ (ρ (thomWord (2 * j) 0)) ≤ (2 ^ 12)⁻¹ / 2 ^ j := by
  set x : ℕ → ℤ → ℝ := fun n k => ℓ (ρ (thomWord n k))
  have hs : x 0 m ≤ (2 ^ 12)⁻¹ := by
    simp only [x]
    rw [thomLength_zero hℓ]
    have : baseExp (m : ℤ) = m := by
      have := baseExp_of_pos (k := (m : ℤ)) (by exact_mod_cast hm1)
      exact_mod_cast this
    rwa [this]
  have := spread_of_small (x := x) (fun _ _ => hℓ.nonneg _) (fun _ _ => hℓ.le_two _)
    (fun n k => thomLength_rec hℓ ρ n k) hs j 0 (by
      rw [zero_sub, abs_neg, Nat.abs_cast]; exact_mod_cast hmq.trans hj)
  simpa [x] using this

end Group

end TopologyByExample.OpenProblems.Solutions.TbeOp0461
