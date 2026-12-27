/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Algebra.Group.Monoid
public import Mathlib.Algebra.Module.NatInt
public import Mathlib.Algebra.MonoidAlgebra.Module
public import Mathlib.Algebra.Ring.Commute
public import Mathlib.Algebra.Star.Basic
public import Mathlib.LinearAlgebra.Matrix.ConjTranspose
public import Mathlib.LinearAlgebra.Matrix.Trace
import Mathlib.Tactic.Abel
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Stable finiteness of integral group rings

The sum of the identity coefficients on the diagonal of a matrix is a faithful
positive trace. We use finite sums and a binomial estimate to show that every
trace-zero idempotent vanishes. Thus a one-sided inverse of a square matrix
over an integral group ring is a two-sided inverse.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.PresentationHomology

/-! ## An algebraic trace criterion for direct finiteness

Given a faithful positive integral trace, bounds for right multiplication imply
that every trace-zero idempotent vanishes. The estimates use finite sums and
the binomial inequality.
-/

section

open Function

namespace Trace

variable {R : Type*} [Ring R] [StarRing R]

/-- A tracial positive definite form with integral values. -/
structure Data (R : Type*) [Ring R] [StarRing R] where
  /-- The trace. -/
  tr : R →+ ℤ
  /-- Cyclicity for two factors. -/
  cyclic : ∀ x y, tr (x * y) = tr (y * x)
  /-- Invariance under the involution. -/
  adjoint : ∀ x, tr (star x) = tr x
  /-- Nonnegative on squares. -/
  positive : ∀ x, 0 ≤ tr (x * star x)
  /-- Positive definite on squares. -/
  faithful : ∀ x, tr (x * star x) = 0 → x = 0

variable (t : Data R)

/-- Squared length associated with a trace. -/
def q (x : R) : ℤ := t.tr (x * star x)

/-- Right multiplication has a uniform bound on squared lengths. -/
def Bounded (a : R) : Prop := ∃ k : ℕ, ∀ x, q t (x * a) ≤ k * q t x

theorem bounded_zero : Bounded t 0 := by
  exact ⟨0, fun x ↦ by rw [mul_zero, q, zero_mul, map_zero, Nat.cast_zero, zero_mul]⟩

theorem bounded_neg {a : R} (h : Bounded t a) : Bounded t (-a) := by
  obtain ⟨k, hk⟩ := h
  refine ⟨k, fun x ↦ ?_⟩
  rw [mul_neg, q, star_neg, neg_mul_neg]
  exact hk x

private theorem parallelogram (x y : R) :
    q t (x + y) + q t (x - y) = 2 * (q t x + q t y) := by
  simp only [q, star_add, star_sub, mul_add, mul_sub, add_mul, sub_mul, map_add, map_sub]
  ring

theorem bounded_add {a b : R} (h : Bounded t a) (h' : Bounded t b) : Bounded t (a + b) := by
  obtain ⟨j, hj⟩ := h
  obtain ⟨k, hk⟩ := h'
  refine ⟨2 * (j + k), fun x ↦ ?_⟩
  rw [mul_add, Nat.cast_mul, Nat.cast_add, Nat.cast_ofNat]
  have hp : 0 ≤ q t (x * a - x * b) := t.positive _
  linarith only [parallelogram t (x * a) (x * b), hp, hj x, hk x]

/-- Right multiplication by a partial isometry has bound one. -/
theorem bounded_of_projection (a : R)
    (h : a * star a * (a * star a) = a * star a) : Bounded t a := by
  let p := a * star a
  have hp : star p = p := star_mul_star _ _
  have hi : p * p = p := h
  have hc : (1 - p) * star (1 - p) = 1 - p := by
    rw [star_sub, star_one, hp, sub_mul, one_mul, mul_sub, mul_one, hi, sub_self, sub_zero]
  refine ⟨1, fun x ↦ ?_⟩
  have how (y : R) : q t (x * y) = t.tr (x * (y * star y) * star x) := by
    rw [q, star_mul, ← mul_assoc, mul_assoc x y]
  have hx : 0 ≤ q t (x * (1 - p)) := t.positive _
  rw [how, hc, mul_sub, mul_one, sub_mul, map_sub] at hx
  rw [Nat.cast_one, one_mul, how, q]
  exact sub_nonneg.mp hx

section Powers

private def step (a : R) (k : ℕ) := k • (1 : R) - a * star a

private theorem adjoint_step (a : R) (k : ℕ) : star (step a k) = step a k := by
  rw [step, star_sub, star_nsmul, star_one, star_mul_star]

private def moment (a : R) (k n : ℕ) (x : R) : ℤ :=
  t.tr (x * step a k ^ n * star x)

private theorem moment_succ (a : R) (ha : star a = -a) (k n : ℕ) (x : R) :
    moment t a k (n + 1) x = k * moment t a k n x - moment t a k n (x * a) := by
  have hc : Commute a (step a k) := by
    rw [step, ha]
    exact (Commute.one_right a).smul_right k |>.sub_right
      ((Commute.refl _).mul_right (Commute.refl _).neg_right)
  have he : x * a * step a k ^ n = x * step a k ^ n * a := by
    rw [mul_assoc, (hc.pow_right n).eq, mul_assoc]
  have hs : x * step a k ^ (n + 1) = k • (x * step a k ^ n) - x * a * step a k ^ n * star a :=
    by
      rw [pow_succ, ← mul_assoc, he, step, mul_sub _ (k • (1 : R)), mul_smul_comm, mul_one,
        mul_assoc _ a]
  unfold moment
  rw [hs, sub_mul, smul_mul_assoc, map_sub, map_nsmul, nsmul_eq_mul, star_mul, ← mul_assoc]

private theorem moment_nonneg (a : R) (ha : star a = -a) {k : ℕ}
    (hk : ∀ x, q t (x * a) ≤ k * q t x) (n : ℕ) (x : R) : 0 ≤ moment t a k n x := by
  induction n using Nat.twoStepInduction generalizing x with
  | zero => rw [moment, pow_zero, mul_one]; exact t.positive x
  | one =>
    rw [moment_succ t a ha k 0, sub_nonneg, moment, moment, pow_zero, mul_one, mul_one]
    exact hk x
  | more n ih _ =>
    have h := ih (x * step a k)
    rw [moment, star_mul, adjoint_step, ← mul_assoc, mul_assoc (x * _), mul_assoc x,
      ← pow_succ, ← pow_succ'] at h
    exact h

private theorem moment_le (a : R) (ha : star a = -a) {k : ℕ}
    (hk : ∀ x, q t (x * a) ≤ k * q t x) (n : ℕ) (x : R) :
    moment t a k n x ≤ k ^ n * q t x := by
  induction n with
  | zero => rw [moment, pow_zero, mul_one, pow_zero, one_mul]; exact le_rfl
  | succ n ih =>
    rw [moment_succ t a ha, pow_succ', mul_assoc]
    exact (sub_le_self _ (moment_nonneg t a ha hk _ _)).trans
      (mul_le_mul_of_nonneg_left ih (Int.natCast_nonneg _))

end Powers

private theorem skew (p : R) : star (p - star p) = -(p - star p) := by
  rw [star_sub, star_star, neg_sub]

private theorem scalar_estimate (k : ℕ) {b : ℤ} (hb : 0 ≤ b)
    (h : ∀ n : ℕ, 2 * (k + 1 : ℤ) ^ n ≤ (k : ℤ) ^ (n + 1) * b) : False := by
  have hk : (0 : ℤ) ≤ k := Int.natCast_nonneg _
  have ha (n : ℕ) : ((n : ℤ) + 1) * (k : ℤ) ^ n ≤ (k + 1 : ℤ) ^ (n + 1) := by
    induction n with
    | zero => simpa only [Nat.cast_zero, zero_add, pow_zero, one_mul, pow_one] using
        (le_add_of_nonneg_left hk : (1 : ℤ) ≤ k + 1)
    | succ n ih =>
      have hm := mul_le_mul_of_nonneg_right ih hk
      have hp := pow_le_pow_left₀ hk (show (k : ℤ) ≤ k + 1 by omega) (n + 1)
      rw [Nat.cast_succ, pow_succ (k + 1 : ℤ) (n + 1), pow_succ (k : ℤ) n]
      rw [pow_succ (k : ℤ) n] at hp
      linarith only [hm, hp]
  let n := (k * b * (k + 1 : ℤ)).toNat
  have hsn := mul_le_mul_of_nonneg_left (h n) (show (0 : ℤ) ≤ (n : ℤ) + 1 by omega)
  have htn := mul_le_mul_of_nonneg_right (ha n) (mul_nonneg hk hb)
  rw [pow_succ (k : ℤ) n] at hsn
  rw [pow_succ (k + 1 : ℤ) n] at htn
  have hp : 0 < (k + 1 : ℤ) ^ n := pow_pos (by omega) _
  have hz : k * b * ((k : ℤ) + 1) < 2 * ((n : ℤ) + 1) := by unfold n; omega
  linarith only [hsn, htn, mul_lt_mul_of_pos_right hz hp]

variable (p : R) (hp : p * p = p) (k : ℕ)

include hp in
private theorem product (n : ℕ) :
    let a := p - star p
    t.tr (p * step a k ^ n * (a * star a)) = moment t a k n p - t.tr (p * step a k ^ n) := by
  intro a
  have hd : star p * star p = star p := by rw [← star_mul, hp]
  have hl : a * star a * p = p * star p * p - p := by
    rw [show a = p - star p from rfl, star_sub, star_star, sub_mul, mul_sub, mul_sub, hp, hd,
      sub_mul, sub_mul, sub_mul, hp, mul_assoc (star p), hp]
    abel
  have hr : p * (a * star a) = p * star p * p - p := by
    rw [show a = p - star p from rfl, star_sub, star_star, sub_mul,
      mul_sub p (star p), mul_sub (star p) (star p), hp, hd,
      mul_sub, mul_sub, mul_sub, hp, ← mul_assoc, hp, mul_assoc p (star p)]
    abel
  have hc : Commute p (step a k) :=
    ((Commute.one_right p).smul_right k).sub_right (hr.trans hl.symm)
  have he : p * star p * p * step a k ^ n = p * star p * step a k ^ n * p := by
    rw [mul_assoc, (hc.pow_right n).eq, mul_assoc (p * star p)]
  rw [t.cyclic, ← mul_assoc, hl, sub_mul, map_sub, he, t.cyclic _ p, ← mul_assoc,
    ← mul_assoc, hp, mul_assoc, t.cyclic p, moment, t.cyclic _ (star p)]
  rw [mul_assoc, (hc.pow_right n).eq]

private theorem moment_add_one (a : R) (n : ℕ) :
    moment t a k n (p + 1) = moment t a k n p + 2 * t.tr (p * step a k ^ n) +
      moment t a k n 1 := by
  have he : t.tr (step a k ^ n * star p) = t.tr (p * step a k ^ n) := by
    rw [← t.adjoint (p * step a k ^ n), star_mul, star_pow, adjoint_step]
  simp only [moment, add_mul, mul_add, star_add, star_one, one_mul, mul_one, map_add, he]
  ring

include hp in
/-- Every trace-zero idempotent vanishes. -/
theorem idempotent_zero (h : ∀ a, Bounded t a) (hz : t.tr p = 0) : p = 0 := by
  by_contra hn
  have hp1 : 1 ≤ q t p := (show 0 < q t p from
    lt_of_le_of_ne (t.positive p) (Ne.symm (mt (t.faithful _) hn)))
  let a := p - star p
  have hs : star a = -a := skew p
  obtain ⟨k, hk⟩ := h a
  let u (n : ℕ) := t.tr (p * step a k ^ n)
  have hu (n : ℕ) : u (n + 1) = (k + 1 : ℤ) * u n - moment t a k n p := by
    have hm := product t p hp k n
    change t.tr (p * step a k ^ n * (a * star a)) = moment t a k n p - u n at hm
    change t.tr (p * step a k ^ (n + 1)) = _
    have he : step a k ^ (n + 1) = step a k ^ n * (k • (1 : R) - a * star a) :=
      pow_succ _ _
    rw [he, ← mul_assoc, mul_sub, mul_smul_comm, mul_one, map_sub, map_nsmul, nsmul_eq_mul, hm]
    change (k : ℤ) * u n - (moment t a k n p - u n) = _
    ring
  have hsn (n : ℕ) : u (n + 1) ≤ -((k + 1 : ℤ) ^ n) := by
    induction n with
    | zero =>
      have hu0 : u 0 = 0 := by
        change t.tr (p * step a k ^ 0) = 0
        rw [pow_zero, mul_one, hz]
      rw [hu, hu0, mul_zero, zero_sub, pow_zero, moment, pow_zero, mul_one]
      exact neg_le_neg hp1
    | succ n ih =>
      rw [hu, pow_succ', ← mul_neg]
      exact (sub_le_self _ (moment_nonneg t a hs hk _ _)).trans
        (mul_le_mul_of_nonneg_left ih (by omega))
  refine scalar_estimate k (add_nonneg (t.positive p) (t.positive 1)) fun n ↦ ?_
  have hm := moment_nonneg t a hs hk (n + 1) (p + 1)
  rw [moment_add_one] at hm
  change 0 ≤ moment t a k (n + 1) p + 2 * u (n + 1) + moment t a k (n + 1) 1 at hm
  change _ ≤ _ * (q t p + q t 1)
  linarith only [hm, hsn n, moment_le t a hs hk (n + 1) p, moment_le t a hs hk (n + 1) 1]

/-- A faithful positive integral trace with bounded right multiplication yields
direct finiteness. -/
theorem directly_finite (h : ∀ a, Bounded t a) : IsDedekindFiniteMonoid R := by
  refine ⟨fun {x y} hxy ↦ ?_⟩
  suffices 1 - y * x = 0 from (sub_eq_zero.mp this).symm
  refine idempotent_zero t _ ?_ h ?_
  · rw [sub_mul, one_mul, mul_sub, mul_one, mul_assoc y x, ← mul_assoc x y, hxy, one_mul,
      sub_self, sub_zero]
  · rw [map_sub, t.cyclic, hxy, sub_self]

end Trace

end

/-! ## Stable finiteness of integral group rings

For matrices over an integral group ring the sum of the identity coefficients
on the diagonal is a faithful positive trace. Elementary matrices give bounds by
the partial isometry estimate, and these bounds extend by additivity.
-/

section

open MonoidAlgebra

namespace GroupRing

variable {G : Type*} [Group G]

/-- Inversion of group elements, extended linearly. -/
def inversion : ℤ[G] ≃ₗ[ℤ] ℤ[G] := mapDomainLinearEquiv ℤ ℤ (Equiv.inv G)

theorem inversion_single (g : G) (c : ℤ) : inversion (single g c) = single g⁻¹ c :=
  mapDomainLinearEquiv_single ..

theorem coeff_inversion (x : ℤ[G]) (g : G) : (inversion x).coeff g = x.coeff g⁻¹ :=
  Finsupp.equivMapDomain_apply ..

/-- The involution on the integral group ring induced by group inversion. -/
local instance starRing : StarRing ℤ[G] where
  star := inversion
  star_add := map_add _
  star_involutive x := by ext g; rw [coeff_inversion, coeff_inversion, inv_inv]
  star_mul x y := by
    induction x using MonoidAlgebra.induction_linear with
    | zero => rw [zero_mul, map_zero, mul_zero]
    | add x x' hx hx' => rw [add_mul, map_add, map_add, mul_add, hx, hx']
    | single g c =>
      induction y using MonoidAlgebra.induction_linear with
      | zero => rw [mul_zero, map_zero, zero_mul]
      | add y y' hy hy' => rw [mul_add, map_add, map_add, add_mul, hy, hy']
      | single h d =>
        rw [single_mul_single, inversion_single, inversion_single, inversion_single,
          single_mul_single, mul_inv_rev, mul_comm c d]

/-- Coefficient of the identity. -/
def atOne : ℤ[G] →+ ℤ where
  toFun x := x.coeff 1
  map_zero' := rfl
  map_add' _ _ := rfl

theorem cyclic (x y : ℤ[G]) : atOne (x * y) = atOne (y * x) := by
  induction x using MonoidAlgebra.induction_linear with
  | zero => rw [zero_mul, mul_zero]
  | add x z hx hz => rw [add_mul, mul_add, map_add, map_add, hx, hz]
  | single g c =>
    change (single g c * y).coeff 1 = (y * single g c).coeff 1
    rw [coeff_single_mul_apply, coeff_mul_single_apply, mul_one, one_mul, mul_comm]

theorem adjoint (x : ℤ[G]) : atOne (star x) = atOne x := by
  change (inversion x).coeff 1 = _
  rw [coeff_inversion, inv_one]
  rfl

theorem square (x : ℤ[G]) :
    atOne (x * star x) = ∑ g ∈ x.coeff.support, x.coeff g * x.coeff g := by
  have he := congrArg (fun y ↦ atOne (y * star x)) (sum_coeff_single x)
  rw [← he, Finsupp.sum, Finset.sum_mul, map_sum]
  refine Finset.sum_congr rfl fun g _ ↦ ?_
  change (single g (x.coeff g) * inversion x).coeff 1 = _
  rw [coeff_single_mul_apply, mul_one, coeff_inversion, inv_inv]

theorem nonneg (x : ℤ[G]) : 0 ≤ atOne (x * star x) := by
  rw [square]
  exact Finset.sum_nonneg fun _ _ ↦ mul_self_nonneg _

theorem faithful (x : ℤ[G]) (h : atOne (x * star x) = 0) : x = 0 := by
  rw [square, Finset.sum_eq_zero_iff_of_nonneg (fun _ _ ↦ mul_self_nonneg _)] at h
  ext g
  by_cases hg : g ∈ x.coeff.support
  · exact mul_self_eq_zero.mp (h g hg)
  · exact Finsupp.notMem_support_iff.mp hg

variable {I : Type*} [Fintype I] [DecidableEq I]

/-- The integral trace on matrices with group-ring entries. -/
def matrixTrace : Trace.Data (Matrix I I ℤ[G]) where
  tr := atOne.comp (Matrix.traceAddMonoidHom _ _)
  cyclic x y := by
    change atOne (∑ i, (x * y) i i) = atOne (∑ i, (y * x) i i)
    simp only [Matrix.mul_apply, map_sum]
    rw [Finset.sum_comm]
    exact Finset.sum_congr rfl fun i _ ↦ Finset.sum_congr rfl fun j _ ↦ cyclic _ _
  adjoint x := by
    change atOne (∑ i, star x i i) = atOne (∑ i, x i i)
    simp only [Matrix.star_apply, map_sum, adjoint]
  positive x := by
    change 0 ≤ atOne (∑ i, (x * star x) i i)
    simp only [Matrix.mul_apply, Matrix.star_apply, map_sum]
    exact Finset.sum_nonneg fun _ _ ↦ Finset.sum_nonneg fun _ _ ↦ nonneg _
  faithful x h := by
    change atOne (∑ i, (x * star x) i i) = 0 at h
    simp only [Matrix.mul_apply, Matrix.star_apply, map_sum] at h
    ext i j : 1
    exact faithful _ ((Finset.sum_eq_zero_iff_of_nonneg (fun _ _ ↦ nonneg _)).mp
      ((Finset.sum_eq_zero_iff_of_nonneg
        (fun _ _ ↦ Finset.sum_nonneg fun _ _ ↦ nonneg _)).mp h i (Finset.mem_univ _))
      j (Finset.mem_univ _))

theorem bounded_generator (i j : I) (g : G) :
    Trace.Bounded matrixTrace (Matrix.single i j (single g (1 : ℤ))) := by
  refine Trace.bounded_of_projection _ _ ?_
  rw [Matrix.star_eq_conjTranspose, Matrix.conjTranspose_single, Matrix.single_mul_single_same,
    Matrix.single_mul_single_same]
  change Matrix.single _ _ (single g (1 : ℤ) * inversion (single g 1) *
    (single g 1 * inversion (single g 1))) = Matrix.single i i (single g (1 : ℤ) *
      inversion (single g 1))
  rw [inversion_single, single_mul_single, mul_inv_cancel, one_mul, ← one_def, one_mul]

theorem bounded (x : Matrix I I ℤ[G]) : Trace.Bounded matrixTrace x := by
  induction x using Matrix.induction_on' with
  | h_zero => exact Trace.bounded_zero _
  | h_add _ _ hx hy => exact Trace.bounded_add _ hx hy
  | h_std_basis i j a =>
    induction a using MonoidAlgebra.induction_linear with
    | zero => rw [Matrix.single_zero]; exact Trace.bounded_zero _
    | add _ _ hx hy => rw [Matrix.single_add]; exact Trace.bounded_add _ hx hy
    | single g c =>
      have base (n : ℕ) : Trace.Bounded matrixTrace (Matrix.single i j (single g (n : ℤ))) := by
        induction n with
        | zero =>
          rw [Nat.cast_zero, single_zero, Matrix.single_zero]
          exact Trace.bounded_zero _
        | succ n ih =>
          rw [Nat.cast_succ, single_add, Matrix.single_add]
          exact Trace.bounded_add _ ih (bounded_generator _ _ _)
      rcases Int.eq_nat_or_neg c with ⟨n, rfl | rfl⟩
      · exact base n
      · rw [single_neg, ← Matrix.single_neg]
        exact Trace.bounded_neg _ (base n)

end GroupRing

/-- Integral group rings are stably finite. This uses only the algebra of finite
matrices and sums, even when the group is infinite. -/
theorem stablyFinite_groupRing (G : Type*) [Group G] : IsStablyFiniteRing ℤ[G] :=
  letI := GroupRing.starRing (G := G)
  ⟨fun _ ↦ Trace.directly_finite GroupRing.matrixTrace GroupRing.bounded⟩

end

end TopologyByExample.PresentationHomology
