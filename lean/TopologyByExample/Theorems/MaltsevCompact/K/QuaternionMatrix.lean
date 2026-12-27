/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.MaltsevCompact.Quaternions
public import TopologyByExample.Theorems.MaltsevCompact.K.Bundle
import Mathlib.Tactic.Ring

/-!
# Two-dimensional complex coordinates for the quaternion sphere

A unit quaternion with complex coordinates a and b determines a
special unitary matrix with top row (a, b). Left scalar multiplication
multiplies its two rows by inverse characters.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.MaltsevCompact.K

open ContinuousLinearMap
open scoped ComplexConjugate

theorem sphere_coords (x : Q) :
    first x * star (first x) + second x * star (second x) = 1 := by
  have h : Complex.normSq (first x) + Complex.normSq (second x) = 1 := by
    rw [← show Quaternion.normSq x.val = 1 by
      rw [Quaternion.normSq_eq_norm_mul_self, norm_Q, one_mul]]
    simp [Complex.normSq_apply, Quaternion.normSq_def', first, second, sq, add_assoc]
  change first x * conj (first x) + second x * conj (second x) = 1
  rw [Complex.mul_conj, Complex.mul_conj, ← Complex.ofReal_add, h, Complex.ofReal_one]

variable {V : Type} [NormedAddCommGroup V] [NormedSpace ℂ V]

/-- Two-row transformation with first row (a, b). -/
def rows (V : Type) [NormedAddCommGroup V] [NormedSpace ℂ V]
    (a b : ℂ) : (V × V) →L[ℂ] (V × V) :=
  (a • fst ℂ V V + b • snd ℂ V V).prod
    ((-star b) • fst ℂ V V + star a • snd ℂ V V)

theorem rows_apply (a b : ℂ) (v : V × V) : rows V a b v =
    (a • v.1 + b • v.2, (-star b) • v.1 + star a • v.2) := rfl

theorem rows_left (a b : ℂ) (h : a * star a + b * star b = 1) (v : V × V) :
    rows V (star a) (-b) (rows V a b v) = v := by
  rw [rows_apply, rows_apply]
  simp only [star_neg, star_star, neg_neg, smul_add, smul_smul]
  have e : star a * a + -b * -star b = 1 := by rw [neg_mul_neg, mul_comm (star a), h]
  have f : star a * b + -b * star a = 0 := by ring
  apply Prod.ext
  · simp only
    rw [add_add_add_comm, ← add_smul, ← add_smul, e, f, one_smul, zero_smul, add_zero]
  · simp only
    rw [add_add_add_comm, ← add_smul, ← add_smul]
    have hx : star b * a + a * -star b = 0 := by ring
    have hy : star b * b + a * star a = 1 := by rw [mul_comm (star b), add_comm, h]
    rw [hx, hy, zero_smul, one_smul, zero_add]

theorem rows_right (a b : ℂ) (h : a * star a + b * star b = 1) (v : V × V) :
    rows V a b (rows V (star a) (-b) v) = v := by
  have he : star a * star (star a) + -b * star (-b) = 1 := by
    rw [star_star, star_neg, neg_mul_neg, mul_comm (star a), h]
  simpa only [star_star, neg_neg] using rows_left _ _ he v

theorem rows_map (a b : ℂ) (A : V →L[ℂ] V) (v : V × V) :
    rows V a b (A v.1, A v.2) = (A (rows V a b v).1, A (rows V a b v).2) := by
  simp [rows_apply]

theorem rows_scalar (z : Circle) (x : Q) (v : V × V) :
    rows V (first (scalar z * x)) (second (scalar z * x)) v =
      ((z : ℂ) • (rows V (first x) (second x) v).1,
       ((z⁻¹ : Circle) : ℂ) • (rows V (first x) (second x) v).2) := by
  have he : ((z⁻¹ : Circle) : ℂ) = star (z : ℂ) := Circle.coe_inv_eq_conj z
  simp only [first_scalar, second_scalar, rows_apply, he, star_mul, mul_smul, smul_add,
    neg_smul, smul_neg]
  rw [smul_comm (star (second x)), smul_comm (star (first x))]

theorem continuous_rows [FiniteDimensional ℂ V] {Y : Type} [TopologicalSpace Y] {a b : Y → ℂ}
    (ha : Continuous a) (hb : Continuous b) : Continuous fun y ↦ rows V (a y) (b y) := by
  unfold rows
  apply continuous_clm_apply.mpr
  intro v
  exact (((ha.smul continuous_const).add (hb.smul continuous_const)).prodMk
    ((hb.star.neg.smul continuous_const).add (ha.star.smul continuous_const)))

end TopologyByExample.MaltsevCompact.K
