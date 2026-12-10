/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp2156.Cubic
public import Mathlib.Analysis.Complex.Basic
import Mathlib.RingTheory.Polynomial.Resultant.Basic
import Mathlib.Tactic

/-!
# The conjugate embeddings of the cubic order

The resultant gives integrality of the norm. Reduction of a polynomial to degree at most
two gives integrality of the trace.

The proof was written by an AI model (OpenAI's Codex, GPT-6.2 Astra) and checked by Claude
agents and by Lean.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

public section

open Polynomial
open scoped ComplexConjugate

namespace TopologyByExample.OpenProblems.Solutions.TbeOp2156

private theorem reduce_poly (p : ℤ[X]) :
    ∃ a b c : ℤ, ∀ x : ℂ, x ^ 3 + x ^ 2 - 1 = 0 →
      aeval x p = (a : ℂ) + b * x + c * x ^ 2 := by
  induction p using Polynomial.induction_on with
  | C k => exact ⟨k, 0, 0, by simp⟩
  | add p q hp hq =>
    obtain ⟨a, b, c, h₁⟩ := hp
    obtain ⟨d, e, f, h₂⟩ := hq
    refine ⟨a + d, b + e, c + f, fun x hx => ?_⟩
    rw [map_add, h₁ x hx, h₂ x hx]
    push_cast
    ring
  | monomial n k ih =>
    obtain ⟨a, b, c, h⟩ := ih
    refine ⟨c, a, b - c, fun x hx => ?_⟩
    rw [pow_succ, ← mul_assoc, map_mul, h x hx, aeval_X]
    push_cast
    linear_combination (c : ℂ) * hx

private theorem conjugate_exists {r : ℝ} (hr : 0 < r) (hr' : r < 1)
    (he : r ^ 3 + r ^ 2 - 1 = 0) :
    ∃ z : ℂ, (r : ℂ) + z + conj z = -1 ∧
      (r : ℂ) * z + r * conj z + z * conj z = 0 ∧ (r : ℂ) * z * conj z = 1 := by
  have hlow : 1 / 3 < r := by
    by_contra! h
    nlinarith [mul_nonneg (sq_nonneg r) (sub_nonneg.mpr hr'.le),
      mul_nonneg hr.le (sub_nonneg.mpr hr'.le)]
  let v := (-1 - r) / 2
  have hv : 0 ≤ r + r ^ 2 - v ^ 2 := by
    dsimp [v]
    nlinarith [mul_nonneg (by linarith : 0 ≤ 3 * r - 1) (by linarith : 0 ≤ r + 1)]
  let z : ℂ := ⟨v, Real.sqrt (r + r ^ 2 - v ^ 2)⟩
  have hsum : z + conj z = ((-1 - r : ℝ) : ℂ) := by
    rw [Complex.add_conj]
    congr 1
    change 2 * ((-1 - r) / 2) = _
    ring
  have hprod : z * conj z = ((r + r ^ 2 : ℝ) : ℂ) := by
    rw [Complex.mul_conj]
    congr 1
    change v * v + _ * _ = _
    nlinarith [Real.sq_sqrt hv]
  refine ⟨z, ?_, ?_, ?_⟩
  · rw [add_assoc, hsum]
    push_cast
    ring
  · rw [← mul_add, hsum, hprod]
    push_cast
    ring
  · rw [mul_assoc, hprod]
    push_cast
    exact_mod_cast (show r * (r + r ^ 2) = 1 by nlinarith only [he])

private theorem eval_real (r : ℝ) (p : ℤ[X]) :
    aeval (r : ℂ) p = ((aeval r p : ℝ) : ℂ) :=
  aeval_algHom_apply Complex.ofRealHom.toIntAlgHom r p

private theorem eval_conj (z : ℂ) (p : ℤ[X]) :
    aeval (conj z) p = conj (aeval z p) :=
  aeval_algHom_apply (starRingEnd ℂ).toIntAlgHom z p

/-- A nonreal embedding at which the norm is the real value times the norm square,
and the trace is the real value plus twice the real part. Both quantities are integers. -/
theorem cubic_conjugate {r : ℝ} (hr : 0 < r) (hr' : r < 1)
    (he : r ^ 3 + r ^ 2 - 1 = 0) :
    ∃ z : ℂ, z ^ 3 + z ^ 2 - 1 = 0 ∧
      ∀ p : ℤ[X], (∃ N : ℤ, (N : ℝ) = aeval r p * Complex.normSq (aeval z p)) ∧
        (∃ T : ℤ, (T : ℝ) = aeval r p + 2 * (aeval z p).re) := by
  obtain ⟨z, hs, hpair, hp⟩ := conjugate_exists hr hr' he
  have split : cubic.map (algebraMap ℤ ℂ) =
      (X - C (r : ℂ)) * (X - C z) * (X - C (conj z)) := by
    calc
      _ = X ^ 3 - C ((r : ℂ) + z + conj z) * X ^ 2 +
          C ((r : ℂ) * z + r * conj z + z * conj z) * X - C ((r : ℂ) * z * conj z) := by
        simp [cubic, hs, hpair, hp]
      _ = _ := by simp only [map_add, map_mul]; ring
  have hz : z ^ 3 + z ^ 2 - 1 = 0 := by
    simpa [cubic] using congrArg (eval z) split
  have hz' : (conj z) ^ 3 + (conj z) ^ 2 - 1 = 0 := by
    simpa [cubic] using congrArg (eval (conj z)) split
  refine ⟨z, hz, fun p => ⟨?_, ?_⟩⟩
  · let N := cubic.resultant p 3 p.natDegree
    refine ⟨N, Complex.ofReal_injective ?_⟩
    let q := p.map (algebraMap ℤ ℂ)
    let L (u : ℂ) : ℂ[X] := X - C u
    have d (u : ℂ) : (L u).natDegree = 1 := natDegree_X_sub_C u
    have d₂ : (L r * L z).natDegree = 2 := by
      rw [natDegree_mul (X_sub_C_ne_zero _) (X_sub_C_ne_zero _), d, d]
    have hq : q.natDegree ≤ p.natDegree := natDegree_map_le
    have eqn : (N : ℂ) = aeval (r : ℂ) p * aeval z p * aeval (conj z) p := by
      change (algebraMap ℤ ℂ) (cubic.resultant p 3 p.natDegree) = _
      rw [← resultant_map_map, split]
      change ((L r * L z) * L (conj z)).resultant q 3 p.natDegree = _
      have h₁ := resultant_mul_left (L r * L z) (L (conj z)) q _ hq
      have h₂ := resultant_mul_left (L r) (L z) q _ hq
      rw [d₂, d] at h₁
      rw [d, d] at h₂
      rw [h₁, h₂]
      simp only [L, resultant_X_sub_C_left q p.natDegree _ hq, q, eval_map_algebraMap]
    rw [eval_real, eval_conj, mul_assoc, Complex.mul_conj] at eqn
    exact_mod_cast eqn
  · obtain ⟨a, b, c, h⟩ := reduce_poly p
    refine ⟨3 * a - b + c, Complex.ofReal_injective ?_⟩
    have h₂ : (r : ℂ) ^ 2 + z ^ 2 + (conj z) ^ 2 = 1 := by
      linear_combination ((r : ℂ) + z + conj z - 1) * hs - 2 * hpair
    have et : aeval (r : ℂ) p + aeval z p + aeval (conj z) p = (3 * a - b + c : ℤ) := by
      rw [h _ (by exact_mod_cast he), h _ hz, h _ hz']
      push_cast
      linear_combination (b : ℂ) * hs + (c : ℂ) * h₂
    rw [eval_real, eval_conj, add_assoc, Complex.add_conj] at et
    exact_mod_cast et.symm

end TopologyByExample.OpenProblems.Solutions.TbeOp2156
