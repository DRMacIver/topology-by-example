/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import Mathlib.Algebra.Polynomial.SpecificDegree
public import Mathlib.FieldTheory.Minpoly.IsIntegrallyClosed
public import Mathlib.Basic.Real.Basic
public import Mathlib.Data.ZMod.Basic
import Mathlib.Tactic

/-!
# Polynomial identities at the cubic Bernoulli parameter

An integral polynomial identity at the parameter transfers to every root of the cubic,
including its root modulo five.

The proof was written by an AI model (OpenAI's Codex, GPT-6.2 Astra) and checked by Claude
agents and by Lean.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

public section

open Polynomial

namespace TopologyByExample.OpenProblems.Solutions.TbeOp2156

/-- The cubic polynomial defining the parameter in Mauldin's question. -/
@[expose] noncomputable def cubic : ℤ[X] := X ^ 3 + X ^ 2 - 1

private theorem cubic_monic : cubic.Monic := by
  unfold cubic
  monicity <;> decide

private theorem cubic_natDegree : cubic.natDegree = 3 := by
  unfold cubic
  compute_degree!

private theorem cubic_irreducible : Irreducible cubic := by
  apply (cubic_monic.irreducible_iff_roots_eq_zero_of_degree_le_three
    (by rw [cubic_natDegree]; decide) (by rw [cubic_natDegree])).mpr
  rw [roots_eq_zero_iff_not_isRoot cubic_monic.ne_zero]
  intro k h
  have h₁ : k ^ 2 * (k + 1) = 1 := by
    simp only [cubic, IsRoot, eval_sub, eval_add, eval_pow, eval_X, eval_one] at h
    linarith only [h, show k ^ 2 * (k + 1) = k ^ 3 + k ^ 2 by ring]
  rcases lt_trichotomy k 0 with hneg | rfl | hpos
  · have := mul_nonpos_of_nonneg_of_nonpos (sq_nonneg k) (show k + 1 ≤ 0 by omega)
    omega
  · norm_num at h₁
  · have := mul_le_mul_of_nonneg_right (show 1 ≤ k + 1 by omega) (sq_nonneg k)
    nlinarith [sq_nonneg (k - 1)]

/-- Every integral polynomial identity at the real parameter holds at every root of its cubic. -/
theorem transfer_zero {r : ℝ} (hr : r ^ 3 + r ^ 2 - 1 = 0) {p : ℤ[X]}
    (hp : aeval r p = 0) {A : Type*} [CommRing A] (x : A)
    (hx : x ^ 3 + x ^ 2 - 1 = 0) : aeval x p = 0 := by
  have he : aeval r cubic = 0 := by simpa [cubic] using hr
  have hi : IsIntegral ℤ r := ⟨cubic, cubic_monic, he⟩
  obtain ⟨q, hq⟩ := minpoly.isIntegrallyClosed_dvd hi he
  have hqu : IsUnit q := (cubic_irreducible.isUnit_or_isUnit hq).resolve_left
    (minpoly.not_isUnit ℤ r)
  have hd : cubic ∣ p := by
    rw [hq]
    exact (associated_mul_unit_right _ _ hqu).dvd_iff_dvd_left.mp
      (minpoly.isIntegrallyClosed_dvd hi hp)
  obtain ⟨v, rfl⟩ := hd
  simp [cubic, hx]

end TopologyByExample.OpenProblems.Solutions.TbeOp2156
