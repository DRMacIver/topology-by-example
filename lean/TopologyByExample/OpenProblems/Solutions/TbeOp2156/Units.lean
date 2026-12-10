/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp2156.NormTrace
import Mathlib.Tactic

/-!
# Complementary positive units in the cubic order

The two norm equations constrain the trace. Reduction modulo five eliminates two of
the four possible traces for the larger of the two complementary biases.

The proof was written by an AI model (OpenAI's Codex, GPT-6.2 Astra) and checked by Claude
agents and by Lean.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

public section

open Polynomial
open scoped ComplexConjugate

namespace TopologyByExample.OpenProblems.Solutions.TbeOp2156

private theorem norm_one {r : ℝ} {z : ℂ} (he : r ^ 3 + r ^ 2 - 1 = 0)
    (hz : z ^ 3 + z ^ 2 - 1 = 0)
    (hN : ∀ p : ℤ[X], ∃ N : ℤ, (N : ℝ) = aeval r p * Complex.normSq (aeval z p))
    (p v : ℤ[X]) (hs : 0 ≤ aeval r p) (hv : aeval r p * aeval r v = 1) :
    aeval r p * Complex.normSq (aeval z p) = 1 := by
  obtain ⟨N, h₁⟩ := hN p
  obtain ⟨M, h₂⟩ := hN v
  have hm : aeval z p * aeval z v = 1 := by
    have ht := transfer_zero he (p := p * v - 1) (by simp [hv]) z hz
    exact sub_eq_zero.mp (by simpa using ht)
  have hNM : (N : ℝ) * M = 1 := by
    rw [h₁, h₂, mul_mul_mul_comm, ← Complex.normSq_mul, hv, hm]
    simp
  have hn := Int.eq_one_or_neg_one_of_mul_eq_one (show N * M = 1 by exact_mod_cast hNM)
  have hn' : 0 ≤ (N : ℝ) := h₁ ▸ mul_nonneg hs (Complex.normSq_nonneg _)
  rcases hn with h | h
  · simpa [h] using h₁.symm
  · norm_num [h] at hn'

private theorem no_mod_five (t : ℤ) (ht : t = -2 ∨ t = 0) (y : ZMod 5) :
    y ^ 3 - (t : ZMod 5) * y ^ 2 + (t + 1 : ZMod 5) * y - 1 ≠ 0 := by
  rcases ht with rfl | rfl <;> revert y <;> decide

private theorem classify_larger {r s : ℝ} (hr : 0 < r) (hr' : r < 1)
    (he : r ^ 3 + r ^ 2 - 1 = 0) (hs : 1 / 2 ≤ s) (hs' : s ≤ 1)
    (p v w : ℤ[X]) (hps : aeval r p = s) (hv : s * aeval r v = 1)
    (hw : (1 - s) * aeval r w = 1) : s = r ∨ s = r ^ 2 := by
  obtain ⟨z, hz, hi⟩ := cubic_conjugate hr hr' he
  let u := aeval z p
  have h₁ : s * Complex.normSq u = 1 := by
    simpa only [hps, u] using norm_one he hz (fun q => (hi q).1) p v (by linarith) (hps ▸ hv)
  have h₂ : (1 - s) * (1 + Complex.normSq u - 2 * u.re) = 1 := by
    have h := norm_one he hz (fun q => (hi q).1) (1 - p) w
      (by simp [hps]; linarith) (by simpa [hps] using hw)
    simpa [hps, u, Complex.normSq_sub] using h
  obtain ⟨a, ha⟩ := (hi p).2
  change (a : ℝ) = aeval r p + 2 * u.re at ha
  rw [hps] at ha
  have eqn : s ^ 3 - (a : ℝ) * s ^ 2 + (a + 1) * s - 1 = 0 := by
    linear_combination (-s) * h₂ + (1 - s) * h₁ + (s - s ^ 2) * ha
  have hlow : -3 < (a : ℝ) := by
    have hn : Complex.normSq u ≤ 2 := by
      nlinarith [mul_nonneg (by linarith : 0 ≤ s - 1 / 2) (Complex.normSq_nonneg u)]
    by_contra! h
    have hh : u.re ≤ -(3/2) := by linarith
    nlinarith [Complex.re_sq_le_normSq u,
      mul_nonneg (by linarith : 0 ≤ -u.re - 3 / 2) (by linarith : 0 ≤ -u.re + 3 / 2)]
  have hhigh : (a : ℝ) < 2 := by
    by_contra! h
    have hs0 : 0 < s := by linarith
    nlinarith [mul_nonneg (sub_nonneg.mpr h) (mul_nonneg hs0.le (sub_nonneg.mpr hs')),
      mul_nonneg (by linarith : 0 ≤ 2 * s - 1) (sub_nonneg.mpr hs'), pow_pos hs0 3]
  have hn : ¬(a = -2 ∨ a = 0) := by
    intro h
    let q : ℤ[X] := p ^ 3 - C a * p ^ 2 + (C a + 1) * p - 1
    have hq : aeval r q = 0 := by simpa [q, hps] using eqn
    have h₅ := transfer_zero he hq (3 : ZMod 5) (by decide)
    exact no_mod_five a h (aeval (3 : ZMod 5) p) (by simpa [q] using h₅)
  have hlow' : (-3 : ℤ) < a := by exact_mod_cast hlow
  have hhigh' : a < (2 : ℤ) := by exact_mod_cast hhigh
  have hcases : a = -1 ∨ a = 1 := by omega
  rcases hcases with rfl | rfl
  · left
    have h : (s - r) * (s ^ 2 + s * r + r ^ 2 + s + r) = 0 := by
      norm_num at eqn
      linear_combination eqn - he
    have hp : 0 < s := by linarith
    exact sub_eq_zero.mp ((mul_eq_zero.mp h).resolve_right (by positivity))
  · right
    have hroot : (r ^ 2) ^ 3 - (r ^ 2) ^ 2 + 2 * r ^ 2 - 1 = 0 := by
      linear_combination (r ^ 3 - r ^ 2 + 1) * he
    have h : (s - r ^ 2) * (s ^ 2 + s * r ^ 2 + (r ^ 2) ^ 2 - s - r ^ 2 + 2) = 0 := by
      norm_num at eqn
      linear_combination eqn - hroot
    have hr₂ : r ^ 2 < 1 := by nlinarith [mul_pos hr (sub_pos.mpr hr')]
    have hs0 : 0 ≤ s := by linarith
    exact sub_eq_zero.mp ((mul_eq_zero.mp h).resolve_right (ne_of_gt (by
      nlinarith [sq_nonneg s, sq_nonneg (r ^ 2), mul_nonneg hs0 (sq_nonneg r)])))

/-- Classification of positive complementary units when both have inverses in the cubic order. -/
theorem classify_bias {r s : ℝ} (hr : 0 < r) (hr' : r < 1)
    (he : r ^ 3 + r ^ 2 - 1 = 0) (hs : 0 ≤ s) (hs' : s ≤ 1)
    (p v w : ℤ[X]) (hps : aeval r p = s) (hv : s * aeval r v = 1)
    (hw : (1 - s) * aeval r w = 1) :
    s = r ∨ s = 1 - r ∨ s = r ^ 2 ∨ s = 1 - r ^ 2 := by
  by_cases h : 1 / 2 ≤ s
  · rcases classify_larger hr hr' he h hs' p v w hps hv hw with e | e <;> tauto
  · rcases classify_larger hr hr' he (show 1 / 2 ≤ 1 - s by linarith) (by linarith)
      (1 - p) w v (by simp [hps]) hw (by simpa using hv) with e | e
    · exact Or.inr (Or.inl (by linarith))
    · exact Or.inr (Or.inr (Or.inr (by linarith)))

end TopologyByExample.OpenProblems.Solutions.TbeOp2156
