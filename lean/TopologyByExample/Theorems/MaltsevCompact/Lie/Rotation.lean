/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.MaltsevCompact.Lie.ComplexSpan
public import TopologyByExample.Theorems.MaltsevCompact.Lie.Spectral
public import Mathlib.Analysis.SpecialFunctions.Complex.Log

/-!
# Exponentials on Hermitian generators

Write exponentials in units of a full turn, so integral eigenvalues
produce the identity. A scalar translation of the parameter multiplies
the exponential by the corresponding scalar phase.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.MaltsevCompact.Lie

open Matrix NormedSpace
open scoped Matrix.Norms.Frobenius

variable {ι : Type} [Fintype ι] [DecidableEq ι]

attribute [local instance 100] LieRing.ofAssociativeRing

/-- The fundamental period of the complex exponential. -/
def period : ℂ := 2 * Real.pi * Complex.I

theorem period_ne : period ≠ 0 :=
  mul_ne_zero (mul_ne_zero two_ne_zero (Complex.ofReal_ne_zero.mpr Real.pi_ne_zero))
    Complex.I_ne_zero

theorem exp_period (n : ℤ) : Complex.exp (period * (n : ℂ)) = 1 := by
  rw [mul_comm]
  exact Complex.exp_int_mul_two_pi_mul_I n

theorem int_of_exp {x : ℝ} (hx : Complex.exp (period * x) = 1) :
    ∃ n : ℤ, x = (n : ℝ) := by
  obtain ⟨n, hn⟩ := Complex.exp_eq_one_iff.mp hx
  refine ⟨n, Complex.ofReal_injective ?_⟩
  rw [Complex.ofReal_intCast]
  exact mul_left_cancel₀ period_ne (hn.trans (mul_comm _ _))

/-- The exponential map in turns. -/
def rotation (A : Mat ι) := exp (period • A)

theorem continuous_rotation : Continuous (rotation : Mat ι → Mat ι) :=
  continuous_matrix_exp.comp (continuous_const_smul period)

theorem rotation_zero : rotation (0 : Mat ι) = 1 := by
  rw [rotation, smul_zero, exp_zero]

theorem rotation_add {A B : Mat ι} (h : Commute A B) :
    rotation (A + B) = rotation A * rotation B := by
  rw [rotation, rotation, rotation, smul_add]
  exact Matrix.exp_add_of_commute _ _ ((h.smul_left _).smul_right _)

theorem rotation_neg (A : Mat ι) : rotation A * rotation (-A) = 1 := by
  rw [← rotation_add (Commute.refl A).neg_right, add_neg_cancel, rotation_zero]

theorem rotation_nsmul (n : ℕ) (A : Mat ι) : rotation (n • A) = rotation A ^ n := by
  rw [rotation, rotation, smul_comm, Matrix.exp_nsmul]

theorem rotation_period {A : Mat ι} (ha : rotation A = 1) (n : ℤ) :
    rotation ((n : ℝ) • A) = 1 := by
  rw [Int.cast_smul_eq_zsmul]
  cases n with
  | ofNat k => rw [Int.ofNat_eq_natCast, natCast_zsmul, rotation_nsmul, ha, one_pow]
  | negSucc k =>
    rw [Int.negSucc_eq, neg_smul,← Nat.cast_succ, natCast_zsmul]
    simpa only [rotation_nsmul, ha, one_pow, one_mul] using rotation_neg ((k + 1) • A)

theorem rotation_mem {A : Mat ι} {S : Closed ι} (ha : A ∈ S.herm) : rotation A ∈ S := by
  have h : period • A = (2 * Real.pi) • Complex.I • A := by
    rw [real_smul, smul_smul, Complex.ofReal_mul, Complex.ofReal_ofNat, period]
  rw [rotation, h]
  exact S.exp_smul_mem (S.imag_mem ha) _

theorem rotation_byUnitary (U : unitaryGroup ι ℂ) (A : Mat ι) :
    rotation (byUnitary U A) = byUnitary U (rotation A) := by
  rw [rotation,← byUnitary_smul, byUnitary_exp, rotation]

theorem rotation_diagonal (d : ι → ℂ) :
    rotation (diagonal d) = diagonal (fun i ↦ Complex.exp (period * d i)) := by
  rw [rotation,← diagonal_smul, Lie.exp_diagonal]
  rfl

theorem rotation_scalar (z : ℂ) :
    rotation (z • (1 : Mat ι)) = Complex.exp (period * z) • (1 : Mat ι) := by
  rw [← diagonal_one,← diagonal_smul, rotation_diagonal,← diagonal_smul]
  congr 1
  ext i
  simp

end TopologyByExample.MaltsevCompact.Lie
