/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Opit1MobiOrderedCpMauldin
public import TopologyByExample.OpenProblems.Solutions.TbeOp2156.Units

/-!
# Cylinder weights and polynomial divisibility

A one-bit cylinder gives an integer weight polynomial whose endpoint values are zero or one.
Its difference from each endpoint value factors in the cubic order.

The proof was written by an AI model (OpenAI's Codex, GPT-6.2 Astra) and checked by Claude
agents and by Lean.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

public section

open Polynomial
open TopologyByExample.OpenProblems.Opit1MobiOrderedCpMauldin

namespace TopologyByExample.OpenProblems.Solutions.TbeOp2156

private noncomputable def weightPolynomial (n : ℕ) (E : Finset (Fin n → Bool)) : ℤ[X] :=
  ∑ w ∈ E, ∏ i, if w i then X else (1 - X)

private theorem eval_weight (r : ℝ) (n : ℕ) (E : Finset (Fin n → Bool)) :
    aeval r (weightPolynomial n E) = clopenBernoulliWeight r n E := by
  simp only [weightPolynomial, map_sum, map_prod, apply_ite (aeval r), aeval_X, map_sub, map_one]

private theorem eval_weight_endpoint (b : Bool) (n : ℕ) (E : Finset (Fin n → Bool)) :
    (weightPolynomial n E).eval (if b then 1 else 0) =
      if (fun _ : Fin n => b) ∈ E then 1 else 0 := by
  classical
  let y : ℤ := if b then 1 else 0
  have hprod (w : Fin n → Bool) :
      (∏ i, if w i then y else 1 - y) = if (fun _ : Fin n => b) = w then 1 else 0 := by
    split_ifs with he
    · subst w
      cases b <;> simp [y]
    · obtain ⟨i, hi⟩ := Function.ne_iff.mp he
      apply Finset.prod_eq_zero (Finset.mem_univ i)
      cases h : w i <;> cases b <;> simp_all [y]
  change (weightPolynomial n E).eval y = _
  simp only [weightPolynomial, eval_finsetSum, eval_prod, apply_ite (eval y),
    eval_X, eval_sub, eval_one]
  simp_rw [hprod]
  simp

private theorem extract_polynomial {r s : ℝ} (h : BernoulliContinuousImage r s) :
    ∃ p : ℤ[X], aeval s p = r ∧ (p.eval 0 = 0 ∨ p.eval 0 = 1) ∧
      (p.eval 1 = 0 ∨ p.eval 1 = 1) := by
  obtain ⟨f, -, hf⟩ := h
  obtain ⟨m, F, -, hF⟩ := hf 1 {fun _ => true}
  refine ⟨weightPolynomial m F, ?_, ?_, ?_⟩
  · rw [eval_weight]
    simpa [clopenBernoulliWeight] using hF.symm
  · have e := eval_weight_endpoint false m F
    dsimp at e
    rw [e]
    split <;> simp
  · have e := eval_weight_endpoint true m F
    dsimp at e
    rw [e]
    split <;> simp

private theorem parameter_inverse {r : ℝ} (he : r ^ 3 + r ^ 2 - 1 = 0) {e : ℤ}
    (h : e = 0 ∨ e = 1) : ∃ v : ℤ[X], (r - e) * aeval r v = 1 := by
  rcases h with rfl | rfl
  · exact ⟨X + X ^ 2, by simp; nlinarith only [he]⟩
  · have h₅ : 1 - r = r ^ 5 := by linear_combination -(r ^ 2 - r + 1) * he
    have h₁ : r * (r + r ^ 2) = 1 := by nlinarith only [he]
    refine ⟨-(X + X ^ 2) ^ 5, ?_⟩
    simp only [Int.cast_one, map_neg, map_pow, map_add, aeval_X]
    rw [show r - 1 = -r ^ 5 by linarith, neg_mul_neg, ← mul_pow, h₁, one_pow]

private theorem bias_factor {r s : ℝ} (he : r ^ 3 + r ^ 2 - 1 = 0)
    (p q : ℤ[X]) (hp : aeval r p = s) (hq : aeval s q = r) (d : ℤ)
    (h : q.eval d = 0 ∨ q.eval d = 1) :
    ∃ v : ℤ[X], (s - d) * aeval r v = 1 := by
  obtain ⟨v, hv⟩ := parameter_inverse he h
  obtain ⟨k, hk⟩ := X_sub_C_dvd_sub_C_eval (p := q) (a := d)
  have e := congrArg (aeval s) hk
  simp only [map_sub, map_mul, aeval_X, aeval_C, hq] at e
  change r - ((q.eval d : ℤ) : ℝ) = (s - (d : ℝ)) * aeval s k at e
  refine ⟨k.comp p * v, ?_⟩
  rw [map_mul, aeval_comp, hp, ← mul_assoc, ← e, hv]

/-- Mutual continuous images at the cubic parameter force one of the four listed biases. -/
theorem classify_images {r s : ℝ} (hr : 0 < r) (hr' : r < 1)
    (he : r ^ 3 + r ^ 2 - 1 = 0) (hs : 0 ≤ s) (hs' : s ≤ 1)
    (hrs : BernoulliContinuousImage r s) (hsr : BernoulliContinuousImage s r) :
    s = r ∨ s = 1 - r ∨ s = r ^ 2 ∨ s = 1 - r ^ 2 := by
  obtain ⟨p, hp, -, -⟩ := extract_polynomial hsr
  obtain ⟨q, hq, h₀, h₁⟩ := extract_polynomial hrs
  obtain ⟨v, hv⟩ := bias_factor he p q hp hq 0 h₀
  obtain ⟨w, hw⟩ := bias_factor he p q hp hq 1 h₁
  exact classify_bias hr hr' he hs hs' p v (-w) hp (by simpa using hv)
    (by simp only [map_neg]; push_cast at hw; linarith)

end TopologyByExample.OpenProblems.Solutions.TbeOp2156
