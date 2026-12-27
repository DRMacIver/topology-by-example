/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.UnicriticalOrbits
import Mathlib.Algebra.Polynomial.Degree.Operations

/-!
# Degrees along polynomial families of unicritical orbits

We allow the parameter and the starting point to be polynomials
in the same variable. When the first power dominates the parameter,
the leading term evolves as for the power map.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Polynomial Function

namespace TopologyByExample.Unicritical

variable {R : Type*} [CommRing R] {d : ℕ} {P A : R[X]}

/-- Evaluation of the formal orbit when the coefficients and
the evaluation point lie in the same ring. -/
theorem eval_orbitPoly (P A : R[X]) (n : ℕ) (z : R) :
    (orbitPoly d P A n).eval z = (fun w ↦ w ^ d + P.eval z)^[n] (A.eval z) := by
  induction n with
  | zero => rfl
  | succ n ih => rw [orbitPoly, eval_add, eval_pow, ih, iterate_succ_apply']

/-- The starting polynomial is monic and its first power
strictly dominates the parameter polynomial in degree. -/
structure HasMonicGrowth (d : ℕ) (P A : R[X]) : Prop where
  /-- The degree of the dynamical map is at least two. -/
  one_lt : 1 < d
  /-- The initial polynomial is monic. -/
  monic : A.Monic
  /-- The first iterate has strictly higher degree than the parameter. -/
  lt_degree : P.natDegree < d * A.natDegree

namespace HasMonicGrowth

/-- The marked polynomial is nonconstant. -/
theorem pos (h : HasMonicGrowth d P A) : 0 < A.natDegree := by
  have := h.lt_degree
  by_contra! hn
  rw [Nat.eq_zero_of_le_zero hn, mul_zero] at this
  exact Nat.not_lt_zero _ this

/-- Formal iterates remain monic, with the expected degrees. -/
theorem monic_degree (h : HasMonicGrowth d P A) (n : ℕ) :
    (orbitPoly d P A n).Monic ∧ (orbitPoly d P A n).natDegree = d ^ n * A.natDegree := by
  induction n with
  | zero => simpa only [orbitPoly, pow_zero, one_mul, and_true] using h.monic
  | succ n ih =>
    rw [orbitPoly]
    have he := ih.1.natDegree_pow d
    rw [ih.2, ← mul_assoc, ← pow_succ'] at he
    have hs : P.natDegree < (orbitPoly d P A n ^ d).natDegree := by
      rw [he]
      apply h.lt_degree.trans_le
      exact Nat.mul_le_mul_right _ (le_self_pow₀ h.one_lt.le (Nat.succ_ne_zero _))
    exact ⟨(ih.1.pow d).add_of_left (degree_lt_degree hs),
      (natDegree_add_eq_left_of_natDegree_lt hs).trans he⟩

/-- Strict dominance persists at every positive iterate. -/
theorem lt_degree_succ (h : HasMonicGrowth d P A) (n : ℕ) :
    P.natDegree < (orbitPoly d P A (n + 1)).natDegree := by
  rw [(h.monic_degree _).2]
  exact h.lt_degree.trans_le
    (Nat.mul_le_mul_right _ (le_self_pow₀ h.one_lt.le (Nat.succ_ne_zero _)))

/-- Every monic linear marking dominates every affine parameter
at all unicritical degrees. -/
theorem affine [Nontrivial R] (hd : 1 < d) (hp : P.natDegree ≤ 1) (a : R) :
    HasMonicGrowth d P (X + C a) := by
  refine ⟨hd, monic_X_add_C _, ?_⟩
  rw [natDegree_add_C, natDegree_X, mul_one]
  exact hp.trans_lt hd

end HasMonicGrowth

end TopologyByExample.Unicritical
