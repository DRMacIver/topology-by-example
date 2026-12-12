/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import Mathlib.Analysis.InnerProductSpace.Adjoint
public import Mathlib.Analysis.Normed.Ring.Units

/-!
# Uniform commutator and displacement bounds for the Cayley transform

This file was written by Codex (OpenAI, GPT-6) under the direction of Evgenii Pavlov.
-/

@[expose] public section

open scoped RealInnerProductSpace
namespace TopologyByExample.OpenProblems.Solutions.AffineRotations
variable {H : Type*} [NormedAddCommGroup H] [InnerProductSpace ℝ H] [CompleteSpace H] [Nontrivial H]

/-- A small real skew-adjoint operator gives an exactly isometric unit. The estimates
are uniform in the ambient Hilbert space and the finite set of test operators. -/
theorem exists_cayley (T : H →L[ℝ] H) (hs : T.adjoint = -T) (ht : ‖T‖ < 1) :
    ∃ U : (H →L[ℝ] H)ˣ, ‖U.val‖ ≤ 1 ∧ ‖U.inv‖ ≤ 1 ∧ ‖T‖ ≤ ‖U.val - 1‖ ∧
      (∀ x, T x = 0 → U.val x = x) ∧
      ∀ A : H →L[ℝ] H, ‖A * U.val - U.val * A‖ ≤ 2 * ‖A * T - T * A‖ := by
  let M := Units.oneSub T ht
  let P := Units.oneSub (-T) (by simpa using ht)
  let U := P * M⁻¹
  have hm : M.val = 1 - T := rfl
  have hp : P.val = 1 + T := by change 1 - -T = _; abel
  have hu : U.val * M.val = P.val := by simp [U]
  have hmi (x : H) : M.val (M.inv x) = x := by
    exact DFunLike.congr_fun M.val_inv x
  have ho (x : H) : ⟪x,T x⟫ = 0 := by
    have e := T.adjoint_inner_left x x
    rw [hs, neg_apply, inner_neg_left, real_inner_comm (T x) x] at e
    rw [real_inner_comm]
    linarith
  have he (x : H) : ‖P.val x‖ = ‖M.val x‖ := by
    rw [hp,hm]
    change ‖x + T x‖ = ‖x - T x‖
    nlinarith [norm_add_sq_real x (T x), norm_sub_sq_real x (T x),ho x,
      norm_nonneg (x + T x),norm_nonneg (x - T x)]
  have hi (x : H) : ‖U.val x‖ = ‖x‖ := by
    change ‖P.val (M.inv x)‖ = _
    rw [he,hmi]
  have hun : ‖U.val‖ ≤ 1 := ContinuousLinearMap.opNorm_le_bound _ zero_le_one
    (fun x => by simp [hi])
  have hmin : ‖M.inv‖ ≤ 1 := by
    apply ContinuousLinearMap.opNorm_le_bound _ zero_le_one
    intro x
    rw [one_mul, ← hmi x, hm]
    change ‖M.inv (M.inv x - T (M.inv x))‖ ≤ _
    rw [show M.inv (M.inv x - T (M.inv x)) = M.inv x by
      change M.inv (M.val (M.inv x)) = _; rw [hmi]]
    change ‖M.inv x‖ ≤ ‖M.inv x - T (M.inv x)‖
    nlinarith [norm_sub_sq_real (M.inv x) (T (M.inv x)), ho (M.inv x), sq_nonneg ‖T (M.inv x)‖,
      norm_nonneg (M.inv x - T (M.inv x)), norm_nonneg (M.inv x)]
  refine ⟨U,hun,?_,?_,?_,?_⟩
  · apply ContinuousLinearMap.opNorm_le_bound _ zero_le_one
    intro x
    rw [one_mul, ← hi (U.inv x)]
    exact congrArg norm (DFunLike.congr_fun U.val_inv x) |>.le
  · have e : (U.val - 1) * M.val = T + T := by rw [sub_mul,hu,hp,one_mul,hm]; abel
    have hn := norm_mul_le (U.val - 1) M.val
    rw [e, ← two_smul ℝ, norm_smul] at hn
    have hmle : ‖M.val‖ ≤ 2 := by
      rw [hm]; exact (norm_sub_le ..).trans (by rw [norm_one]; linarith)
    have := mul_le_mul_of_nonneg_left hmle (norm_nonneg (U.val-1))
    norm_num at hn
    linarith
  · intro x hx
    have e := DFunLike.congr_fun hu x
    change U.val (M.val x) = P.val x at e
    simpa [hm,hp,hx] using e
  · intro A
    have e : (A * U.val - U.val * A) * M.val = (1 + U.val) * (A * T - T * A) := by
      have e' : U.val * (1 - T) = 1 + T := by simpa [← hm,← hp] using hu
      calc
        _ = A * (U.val * M.val) - U.val * A * M.val := by noncomm_ring
        _ = A * (1 + T) - U.val * A * (1 - T) := by rw [hu,hp,hm]
        _ = (1 + U.val) * (A * T - T * A) + ((1 + T) - U.val * (1 - T)) * A := by noncomm_ring
        _ = _ := by rw [e']; simp
    have h : A * U.val - U.val * A = (1 + U.val) * (A * T - T * A) * M.inv := by
      rw [← e, mul_assoc, M.val_inv, mul_one]
    rw [h]
    calc
      _ ≤ ‖1 + U.val‖ * ‖A * T - T * A‖ * ‖M.inv‖ :=
        (norm_mul_le ..).trans (mul_le_mul_of_nonneg_right (norm_mul_le ..) (norm_nonneg _))
      _ ≤ 2 * ‖A * T - T * A‖ * 1 := by
        gcongr
        exact (norm_add_le ..).trans (by rw [norm_one]; linarith)
      _ = _ := mul_one _

end TopologyByExample.OpenProblems.Solutions.AffineRotations
