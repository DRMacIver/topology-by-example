/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.MaltsevCompact.Lie.Diagonal
public import Mathlib.Analysis.SpecialFunctions.Complex.Circle
public import Mathlib.LinearAlgebra.Eigenspace.Minpoly
public import Mathlib.Order.Interval.Set.Infinite
import Mathlib.Tactic.Linarith

/-!
# A Hermitian Cayley transform of a unitary matrix

Choose a point on the circle outside the finite spectrum. Taking
the Cayley transform there avoids an exceptional eigenvalue and
reduces diagonalization to the Hermitian spectral theorem.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.MaltsevCompact.Lie

open Matrix NormedSpace
open scoped Matrix.Norms.Frobenius

variable {ι : Type} [Fintype ι] [DecidableEq ι]

theorem circle_resolvent (A : Mat ι) :
    ∃ z : Circle, IsUnit ((z : ℂ) • (1 : Mat ι) - A) := by
  have h : Set.InjOn (fun t : ℝ ↦ (Circle.exp t : ℂ)) (Icc 0 Real.pi) := by
    exact fun _ hx _ hy e ↦ Circle.exp_injOn_Icc
      (by linarith [Real.pi_pos] : Real.pi - 0 < 2 * Real.pi) hx hy (Subtype.ext e)
  have hi := (Set.Icc_infinite Real.pi_pos).image h
  by_contra! he
  apply hi
  apply (Matrix.finite_spectrum A).subset
  rintro _ ⟨x, _, rfl⟩
  by_contra hn
  apply he (Circle.exp x)
  simpa only [Algebra.algebraMap_eq_smul_one] using spectrum.notMem_iff.mp hn

theorem cayley {A B : Mat ι} (ha : Aᴴ * A = 1) (hb : Bᴴ * B = 1)
    (h : IsUnit (A - B)) : ∃ X : Mat ι, X.IsHermitian ∧
    X * (A - B) = Complex.I • (A + B) := by
  let X := (Complex.I • (A + B)) * (A - B)⁻¹
  have e : X * (A - B) = Complex.I • (A + B) := by
    unfold X
    rw [mul_assoc, nonsing_inv_mul _ ((isUnit_iff_isUnit_det _).mp h), mul_one]
  have he : (A - B)ᴴ * X * (A - B) = Complex.I • (Aᴴ * B - Bᴴ * A) := by
    rw [mul_assoc, e, mul_smul_comm, conjTranspose_sub, sub_mul, mul_add, mul_add, ha, hb]
    congr 1
    abel
  have hh : ((A - B)ᴴ * X * (A - B)).IsHermitian := by
    rw [he, IsHermitian, conjTranspose_smul, conjTranspose_sub,
      conjTranspose_mul, conjTranspose_mul, conjTranspose_conjTranspose,
      conjTranspose_conjTranspose, show star Complex.I = -Complex.I from Complex.conj_I,
      neg_smul,← smul_neg, neg_sub]
  refine ⟨X,?_, e⟩
  have h' : IsUnit (A - B)ᴴ := h.star
  apply h.mul_right_cancel
  apply h'.mul_left_cancel
  have hh' := hh.eq
  rw [conjTranspose_mul, conjTranspose_mul, conjTranspose_conjTranspose, mul_assoc] at hh'
  simpa only [mul_assoc] using hh'

theorem cayley_unitary (U : unitaryGroup ι ℂ) :
    ∃ (z : ℂ) (X : Mat ι), X.IsHermitian ∧
      X * (z • (1 : Mat ι) - U.val) = Complex.I • (z • (1 : Mat ι) + U.val) := by
  obtain ⟨z, hz⟩ := circle_resolvent U.val
  refine ⟨z, cayley ?_ (unitary_left U) hz⟩
  have he : star (z : ℂ) * (z : ℂ) = 1 := by
    rw [Complex.star_def, Complex.conj_mul', Circle.norm_coe]
    simp
  rw [conjTranspose_smul, conjTranspose_one, smul_mul_assoc, one_mul, smul_smul, he, one_smul]

end TopologyByExample.MaltsevCompact.Lie
