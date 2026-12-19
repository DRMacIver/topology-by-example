/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CWOctNorm
import Mathlib.Tactic.FinCases

/-!
# The orthonormal basis of a Cayley frame

The first four vectors close under multiplication up to signs. Their
right translates by the third member of the frame are therefore orthogonal
to them by skew-adjointness, and mutually orthonormal by norm composition.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open scoped InnerProductSpace

namespace TopologyByExample.CWOct

variable {a b i j k : O}

theorem cycle_pair (ha : ⟪e, a⟫_ℝ = 0) (hb : ⟪e, b⟫_ℝ = 0)
    (hab : ⟪a, b⟫_ℝ = 0) (nb : ‖b‖ = 1) : mul b (mul a b) = a := by
  rw [← neg_eq_iff_eq_neg.mpr (anti_left ha hb hab b), square hb nb, mul_neg, mul_e, neg_neg]

private theorem perp (ha : ⟪e, a⟫_ℝ = 0) (h : ⟪mul a b, k⟫_ℝ = 0) :
    ⟪b, mul a k⟫_ℝ = 0 := by
  rw [skew ha, neg_eq_zero] at h
  exact h

private theorem same_right (k : O) (h : ⟪a, b⟫_ℝ = 0) :
    ⟪mul a k, mul b k⟫_ℝ = 0 := by rw [inner_right, h, mul_zero]

/-- The eight octonions in the prescribed order form an orthonormal family. -/
theorem orthonormal (h : Frame i j k) : Orthonormal ℝ (basisVec i j k) := by
  obtain ⟨nd, ed, id', jd⟩ := pair h.ni h.nj h.ei h.ej h.ij
  obtain ⟨np, ep, ip, kp⟩ := pair h.ni h.nk h.ei h.ek h.ik
  obtain ⟨nq, eq, jq, kq⟩ := pair h.nj h.nk h.ej h.ek h.jk
  obtain ⟨nr, er, dr, kr⟩ := pair nd h.nk ed h.ek h.ijk
  have iq : ⟪i, mul j k⟫_ℝ = 0 :=
    perp h.ej (by rw [← neg_eq_iff_eq_neg.mpr (anti h.ei h.ej h.ij),
      inner_neg_left, h.ijk, neg_zero])
  have jp : ⟪j, mul i k⟫_ℝ = 0 := perp h.ei h.ijk
  have dp : ⟪mul i j, mul i k⟫_ℝ = 0 := by rw [inner_left, h.jk, mul_zero]
  have dq : ⟪mul i j, mul j k⟫_ℝ = 0 :=
    perp h.ej (by rw [cycle_pair h.ei h.ej h.ij h.nj, h.ik])
  have ir : ⟪i, mul (mul i j) k⟫_ℝ = 0 :=
    perp ed (by rw [← neg_eq_iff_eq_neg.mpr (anti h.ei ed id'), square_left h.ei h.ni,
      neg_neg, h.jk])
  have jr : ⟪j, mul (mul i j) k⟫_ℝ = 0 :=
    perp ed (by rw [← neg_eq_iff_eq_neg.mpr (anti h.ej ed jd),
      cycle_pair h.ei h.ej h.ij h.nj, inner_neg_left, h.ik, neg_zero])
  have bv : basisVec i j k = ![e, i, j, mul i j, k, mul i k, mul j k, mul (mul i j) k] := by
    funext n
    fin_cases n <;> rfl
  rw [bv]
  simp only [orthonormal_vecCons_iff, Fin.forall_fin_succ, Matrix.cons_val_zero,
    Matrix.cons_val_succ, Fin.forall_fin_zero, Orthonormal.of_isEmpty, and_true]
  exact ⟨norm_e, ⟨h.ei, h.ej, ed, h.ek, ep, eq, er⟩,
    h.ni, ⟨h.ij, id', h.ik, ip, iq, ir⟩,
    h.nj, ⟨jd, h.jk, jp, jq, jr⟩,
    nd, ⟨h.ijk, dp, dq, dr⟩,
    h.nk, ⟨kp, kq, kr⟩,
    np, ⟨same_right k h.ij, same_right k id'⟩,
    nq, same_right k jd, nr⟩

end TopologyByExample.CWOct
