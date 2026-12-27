/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ComplexDynamics.QuadraticDynamics
public import Mathlib.Analysis.Complex.SqrtDeriv

/-!
# Quadratic inverse branches with a moving centre

The preimage of `w` under `z ↦ z² + c` nearest a chosen nonzero centre `b`
is `b` times the principal square root of `(w-c)/b²`, with a choice in case of a tie.
If the image of `b` and the target point both have size at most `2‖b‖` and
`‖b‖ ≥ 8`, this is a continuous choice within distance four of `b`.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

noncomputable section

open Function

namespace TopologyByExample

/-- The inverse determined by the direction of a nonzero centre. -/
def quadraticBranch (b c w : ℂ) : ℂ := b * Complex.sqrt ((w - c) / b ^ 2)

variable {b c w : ℂ}

/-- The two opposite centres select opposite roots. -/
theorem quadraticBranch_neg (b c w : ℂ) :
    quadraticBranch (-b) c w = -quadraticBranch b c w := by
  simp [quadraticBranch]

/-- For any nonzero centre this is a set-theoretic right inverse. -/
theorem rightInverse_quadraticBranch (hb : b ≠ 0) (c : ℂ) :
    RightInverse (quadraticBranch b c) (quadraticMap c) := by
  intro w
  change (b * Complex.sqrt ((w - c) / b ^ 2)) ^ 2 + c = w
  rw [mul_pow, Complex.sqrt, Complex.cpow_ofNat_inv_pow,
    mul_div_cancel₀ _ (pow_ne_zero 2 hb), sub_add_cancel]

/-- The principal complex square root has nonnegative real part. -/
theorem quadraticBranch_sqrt_re (z : ℂ) : 0 ≤ z.sqrt.re := by
  rw [Complex.sqrt, Complex.cpow_inv_two_re]
  exact Real.sqrt_nonneg _

/-- The distance to the opposite centre is at least the norm of the centre. -/
theorem norm_le_quadraticBranch_add (b c w : ℂ) :
    ‖b‖ ≤ ‖quadraticBranch b c w + b‖ := by
  have he : quadraticBranch b c w + b = b * (Complex.sqrt ((w - c) / b ^ 2) + 1) := by
    rw [mul_add, mul_one]; rfl
  rw [he, norm_mul]
  apply le_mul_of_one_le_right (norm_nonneg _)
  refine le_trans ?_ (Complex.re_le_norm _)
  rw [Complex.add_re, Complex.one_re]
  exact le_add_of_nonneg_left (quadraticBranch_sqrt_re _)

/-- A bound on the displacement obtained from the difference of two squares. -/
theorem quadraticBranch_displacement (hb : b ≠ 0) (c w : ℂ) :
    ‖quadraticBranch b c w - b‖ * ‖b‖ ≤ ‖w - quadraticMap c b‖ := by
  have he : quadraticBranch b c w ^ 2 + c = w := rightInverse_quadraticBranch hb c w
  refine (mul_le_mul_of_nonneg_left (norm_le_quadraticBranch_add b c w)
    (norm_nonneg (quadraticBranch b c w - b))).trans_eq ?_
  rw [← norm_mul, mul_comm, ← sq_sub_sq]
  exact congrArg norm (by change _ = w - (b ^ 2 + c); linear_combination he)

/-- A large reference point whose image has size at most twice its norm. -/
structure QuadraticBranchDomain (b c : ℂ) : Prop where
  /-- Escape estimates used for the inverse branches. -/
  large : 8 ≤ ‖b‖
  /-- The centre maps inside the target disc. -/
  image : ‖quadraticMap c b‖ ≤ 2 * ‖b‖

namespace QuadraticBranchDomain

/-- The reference point is nonzero. -/
theorem ne_zero (h : QuadraticBranchDomain b c) : b ≠ 0 :=
  norm_pos_iff.mp (by linarith [h.large])

/-- Both signs of the centre are allowed. -/
theorem neg (h : QuadraticBranchDomain b c) : QuadraticBranchDomain (-b) c := by
  have he : quadraticMap c (-b) = quadraticMap c b := by
    change (-b) ^ 2 + c = b ^ 2 + c
    rw [neg_sq]
  exact ⟨by rw [norm_neg]; exact h.large, by rw [he, norm_neg]; exact h.image⟩

/-- An estimate uniform on the target disc. -/
theorem target_sub (h : QuadraticBranchDomain b c) (hw : ‖w‖ ≤ 2 * ‖b‖) :
    ‖w - quadraticMap c b‖ ≤ 4 * ‖b‖ := by
  exact (norm_sub_le _ _).trans (by linarith [h.image])

/-- Each selected root lies within distance four of the reference point. -/
theorem close (h : QuadraticBranchDomain b c) (hw : ‖w‖ ≤ 2 * ‖b‖) :
    ‖quadraticBranch b c w - b‖ ≤ 4 :=
  le_of_mul_le_mul_right ((quadraticBranch_displacement h.ne_zero _ _).trans (h.target_sub hw))
    (norm_pos_iff.mpr h.ne_zero)

/-- Both branches map the disc into itself. -/
theorem maps (h : QuadraticBranchDomain b c) (hw : ‖w‖ ≤ 2 * ‖b‖) :
    ‖quadraticBranch b c w‖ ≤ 2 * ‖b‖ := by
  have ha := norm_add_le (quadraticBranch b c w - b) b
  rw [sub_add_cancel] at ha
  linarith [h.close hw, h.large]

/-- The argument of the square root stays strictly to the right of its cut. -/
theorem re_pos (h : QuadraticBranchDomain b c) (hw : ‖w‖ ≤ 2 * ‖b‖) :
    0 < ((w - c) / b ^ 2).re := by
  have hb : b ^ 2 ≠ 0 := pow_ne_zero _ h.ne_zero
  have hr := Complex.re_le_norm (1 - (w - c) / b ^ 2)
  have he : 1 - (w - c) / b ^ 2 = -(w - quadraticMap c b) / b ^ 2 := by
    change _ = -(w - (b ^ 2 + c)) / b ^ 2
    rw [← div_self hb, ← sub_div]
    ring
  rw [Complex.sub_re, Complex.one_re, he, norm_div, norm_neg, norm_pow] at hr
  have ht : ‖w - quadraticMap c b‖ / ‖b‖ ^ 2 < 1 := by
    apply (div_lt_one (pow_pos (norm_pos_iff.mpr h.ne_zero) _)).mpr
    nlinarith [h.large, h.target_sub hw]
  linarith

/-- Uniform Lipschitz constant on the target disc. -/
theorem contracts (h : QuadraticBranchDomain b c) {v : ℂ}
    (hv : ‖v‖ ≤ 2 * ‖b‖) (hw : ‖w‖ ≤ 2 * ‖b‖) :
    ‖quadraticBranch b c v - quadraticBranch b c w‖ * 8 ≤ ‖v - w‖ := by
  let x := quadraticBranch b c v
  let y := quadraticBranch b c w
  have h₁ : ‖(x + y) - (b + b)‖ ≤ 8 := by
    rw [show x + y - (b + b) = (x - b) + (y - b) by ring]
    exact (norm_add_le _ _).trans (by linarith [h.close hv, h.close hw])
  have h₂ := norm_sub_le (x + y) (x + y - (b + b))
  rw [sub_sub_cancel, ← two_mul, norm_mul, Complex.norm_ofNat] at h₂
  rw [← two_mul] at h₁
  have hxy : 8 ≤ ‖x + y‖ := by linarith [h.large]
  have hx : x ^ 2 + c = v := rightInverse_quadraticBranch h.ne_zero c v
  have hy : y ^ 2 + c = w := rightInverse_quadraticBranch h.ne_zero c w
  refine (mul_le_mul_of_nonneg_left hxy (norm_nonneg (x - y))).trans_eq ?_
  rw [← norm_mul, mul_comm, ← sq_sub_sq]
  exact congrArg norm (by linear_combination hx - hy)

end QuadraticBranchDomain

/-- Joint continuity with respect to the moving centre, parameter and target. -/
theorem continuous_quadraticBranch {X : Type*} [TopologicalSpace X] {b c w : X → ℂ}
    (hb : Continuous b) (hc : Continuous c) (hw : Continuous w)
    (hd : ∀ x, QuadraticBranchDomain (b x) (c x)) (ht : ∀ x, ‖w x‖ ≤ 2 * ‖b x‖) :
    Continuous fun x ↦ quadraticBranch (b x) (c x) (w x) := by
  refine hb.mul (continuous_iff_continuousAt.mpr fun x ↦ ?_)
  exact (Complex.continuousAt_sqrt (Or.inl ((hd x).re_pos (ht x)).le)).comp
    (f := fun x ↦ (w x - c x) / b x ^ 2)
    (((hw.sub hc).div (hb.pow 2) fun y ↦ pow_ne_zero _ (hd y).ne_zero).continuousAt)

namespace QuadraticBranchDomain

/-- Iterating one branch starting at the centre stays in the disc. -/
theorem iterate_mem (h : QuadraticBranchDomain b c) (n : ℕ) :
    ‖(quadraticBranch b c)^[n] b‖ ≤ 2 * ‖b‖ := by
  induction n with
  | zero => exact le_mul_of_one_le_left (norm_nonneg _) one_le_two
  | succ n ih =>
    rw [iterate_succ_apply']
    exact h.maps ih

/-- All preimages along this orbit remain close to the chosen centre. -/
theorem iterate_close (h : QuadraticBranchDomain b c) (n : ℕ) :
    ‖(quadraticBranch b c)^[n] b - b‖ ≤ 4 := by
  cases n with
  | zero => simp
  | succ n =>
    rw [iterate_succ_apply']
    exact h.close (h.iterate_mem _)

/-- Sums of any two terms on this backwards orbit have norm greater than one. -/
theorem one_lt_norm_sum (h : QuadraticBranchDomain b c) (i j : ℕ) :
    1 < ‖(quadraticBranch b c)^[i] b + (quadraticBranch b c)^[j] b‖ := by
  let x := (quadraticBranch b c)^[i] b
  let y := (quadraticBranch b c)^[j] b
  have hs : ‖x + y - (b + b)‖ ≤ 8 := by
    rw [show x + y - (b + b) = (x - b) + (y - b) by ring]
    exact (norm_add_le _ _).trans (by linarith [h.iterate_close i, h.iterate_close j])
  have ht := norm_sub_le (x + y) (x + y - (b + b))
  rw [sub_sub_cancel, ← two_mul, norm_mul, Complex.norm_ofNat] at ht
  rw [← two_mul] at hs
  linarith [h.large]

/-- Forward iteration undoes any number of inverse steps. -/
theorem cancel (h : QuadraticBranchDomain b c) {i n : ℕ} (hi : i ≤ n) :
    (quadraticMap c)^[i] ((quadraticBranch b c)^[n] b) = (quadraticBranch b c)^[n - i] b := by
  rw [← Nat.add_sub_of_le hi, iterate_add_apply, Nat.add_sub_cancel_left]
  exact (rightInverse_quadraticBranch h.ne_zero c).iterate i _

end QuadraticBranchDomain

/-- Continuous dependence of the full finite backward orbit on the choice of centre. -/
theorem continuous_iterate_quadraticBranch {X : Type*} [TopologicalSpace X] {b c : X → ℂ}
    (hb : Continuous b) (hc : Continuous c) (hd : ∀ x, QuadraticBranchDomain (b x) (c x)) (n : ℕ) :
    Continuous fun x ↦ (quadraticBranch (b x) (c x))^[n] (b x) := by
  induction n with
  | zero => exact hb
  | succ n ih =>
    simp only [iterate_succ_apply']
    exact continuous_quadraticBranch hb hc ih hd fun x ↦ (hd x).iterate_mem n


end TopologyByExample
