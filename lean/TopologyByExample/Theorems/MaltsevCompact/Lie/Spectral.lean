/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.MaltsevCompact.Lie.Closed
public import Mathlib.Analysis.Matrix.Spectrum

/-!
# Spectral calculus for skew matrices

We record unitary conjugacy for the exponential and the determinant
formula for a skew Hermitian exponent. Only the finite-dimensional
spectral theorem is needed.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.MaltsevCompact.Lie

open Matrix NormedSpace
open scoped Matrix.Norms.Frobenius

variable {ι : Type} [Fintype ι] [DecidableEq ι]

/-- Conjugate a matrix by a unitary. -/
def byUnitary (U : unitaryGroup ι ℂ) (X : Mat ι) := U.val * X * U.valᴴ

theorem unitary_left (U : unitaryGroup ι ℂ) : U.valᴴ * U.val = 1 := U.property.1

theorem unitary_right (U : unitaryGroup ι ℂ) : U.val * U.valᴴ = 1 := U.property.2

theorem byUnitary_left (U : unitaryGroup ι ℂ) (X : Mat ι) :
    byUnitary U X * U.val = U.val * X := by
  rw [byUnitary,mul_assoc,unitary_left,mul_one]

theorem byUnitary_smul (U : unitaryGroup ι ℂ) (a : ℂ) (X : Mat ι) :
    byUnitary U (a • X) = a • byUnitary U X := by
  rw [byUnitary,byUnitary,mul_smul_comm,smul_mul_assoc]

theorem byUnitary_trace (U : unitaryGroup ι ℂ) (X : Mat ι) :
    (byUnitary U X).trace = X.trace := by
  rw [byUnitary,trace_mul_cycle,unitary_left,one_mul]

theorem byUnitary_det (U : unitaryGroup ι ℂ) (X : Mat ι) :
    (byUnitary U X).det = X.det := by
  rw [byUnitary,det_mul,det_mul,mul_comm U.val.det,mul_assoc,
    ← det_mul,unitary_right,det_one,mul_one]

theorem byUnitary_exp (U : unitaryGroup ι ℂ) (X : Mat ι) :
    exp (byUnitary U X) = byUnitary U (exp X) := by
  have h : SemiconjBy U.val X (byUnitary U X) := (byUnitary_left U X).symm
  change exp (byUnitary U X) = U.val * exp X * U.valᴴ
  have he : U.val * exp X = exp (byUnitary U X) * U.val := h.exp_right.eq
  rw [he, mul_assoc, unitary_right, mul_one]

theorem exp_diagonal (d : ι → ℂ) :
    exp (diagonal d) = diagonal (fun i ↦ Complex.exp (d i)) := by
  rw [Matrix.exp_diagonal, Complex.exp_eq_exp_ℂ]
  apply congrArg diagonal
  exact funext fun i ↦ NormedSpace.map_exp (Pi.evalRingHom (fun _ ↦ ℂ) i)
    (continuous_apply i) d

theorem hermitian_spectrum {X : Mat ι} (hx : X.IsHermitian) :
    ∃ (U : unitaryGroup ι ℂ) (d : ι → ℝ), X = byUnitary U (diagonal (fun i ↦ (d i : ℂ))) :=
  ⟨hx.eigenvectorUnitary, hx.eigenvalues, hx.spectral_theorem⟩

theorem skew_spectrum {X : Mat ι} (hx : Xᴴ = -X) :
    ∃ (U : unitaryGroup ι ℂ) (d : ι → ℝ),
      X = byUnitary U (diagonal (fun i ↦ Complex.I * (d i : ℂ))) := by
  have hh : Matrix.IsHermitian ((-Complex.I) • X) := by
    rw [IsHermitian,conjTranspose_smul,hx]
    simp
  obtain ⟨U,d,hd⟩ := hermitian_spectrum hh
  refine ⟨U,d,?_⟩
  have e : diagonal (fun i ↦ Complex.I * (d i : ℂ)) =
      Complex.I • diagonal (fun i ↦ (d i : ℂ)) := by
    ext i j
    by_cases h : i = j <;> simp [h]
  rw [e,byUnitary_smul,← hd,smul_smul,mul_neg,Complex.I_mul_I,neg_neg,one_smul]

theorem det_exp {X : Mat ι} (hx : Xᴴ = -X) : (exp X).det = Complex.exp X.trace := by
  obtain ⟨U,d,rfl⟩ := skew_spectrum hx
  rw [byUnitary_exp, byUnitary_det, byUnitary_trace, Lie.exp_diagonal, det_diagonal,
    trace_diagonal, Complex.exp_sum]

end TopologyByExample.MaltsevCompact.Lie
