/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.SevenSphere.Octonion
public import Mathlib.Analysis.Normed.Group.BallSphere
import Mathlib.Algebra.Group.Fin.Tuple

/-!
# Antipodal symmetry of octonion multiplication

Multiplication is odd in each variable. Left multiplication by the first
imaginary unit squares to the antipodal map.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

namespace TopologyByExample.SevenSphere

private theorem neg_left (x y : Fin 8 → ℝ) : octonionMul (-x) y = -octonionMul x y := by
  simp only [octonionMul, Matrix.neg_cons, Matrix.neg_empty, Pi.neg_apply, neg_mul,
    sub_eq_add_neg, neg_add, neg_neg]

private theorem neg_right (x y : Fin 8 → ℝ) : octonionMul x (-y) = -octonionMul x y := by
  simp only [octonionMul, Matrix.neg_cons, Matrix.neg_empty, Pi.neg_apply, mul_neg,
    sub_eq_add_neg, neg_add, neg_neg]

public theorem sphereMul_neg_left (x y : EuclSphere 7) :
    sphereMul (-x, y) = -sphereMul (x, y) :=
  Subtype.ext (congrArg (WithLp.toLp 2) (neg_left x.val.ofLp y.val.ofLp))

public theorem sphereMul_neg_right (x y : EuclSphere 7) :
    sphereMul (x, -y) = -sphereMul (x, y) :=
  Subtype.ext (congrArg (WithLp.toLp 2) (neg_right x.val.ofLp y.val.ofLp))

private theorem basis_left (x : Fin 8 → ℝ) :
    octonionMul (Pi.single 1 1) x = ![-x 1, x 0, -x 3, x 2, -x 5, x 4, x 7, -x 6] := by
  simp [octonionMul]

private theorem square (x : Fin 8 → ℝ) :
    octonionMul (Pi.single 1 1) (octonionMul (Pi.single 1 1) x) = -x := by
  rw [basis_left, basis_left]
  funext i
  fin_cases i <;> simp

/-- An imaginary unit whose left translation has square the antipodal map. -/
public theorem exists_quarter_turn :
    ∃ j : EuclSphere 7, ∀ x, sphereMul (j, sphereMul (j, x)) = -x := by
  let j : EuclSphere 7 := ⟨WithLp.toLp 2 (Pi.single 1 1), (mem_sphere_iff _).mpr
    (by simp [Fin.sum_univ_eight])⟩
  exact ⟨j, fun x ↦ Subtype.ext (congrArg (WithLp.toLp 2) (square x.val.ofLp))⟩

end TopologyByExample.SevenSphere
