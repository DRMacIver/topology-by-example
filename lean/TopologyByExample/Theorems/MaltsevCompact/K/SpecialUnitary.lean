/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.LinearAlgebra.UnitaryGroup
public import Mathlib.Topology.Instances.Matrix
public import Mathlib.Analysis.Complex.Circle

/-!
# Correcting the determinant of a unitary matrix

Multiplication of a designated row by the conjugate determinant
retracts unitary matrices onto the special unitary group. It respects
multiplication by any scalar of order dividing the size of the matrix.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.MaltsevCompact.K

open Matrix

/-- The special unitary group on the standard coordinates. -/
abbrev SU (n : ℕ) := Matrix.specialUnitaryGroup (Fin n) ℂ

namespace SU

variable {n : ℕ} {A : Matrix (Fin n) (Fin n) ℂ}

/-- A central scalar matrix in the special unitary group. -/
def scalar (z : Circle) (h : z ^ n = 1) : SU n := by
  refine ⟨(z : ℂ) • 1, Matrix.mem_specialUnitaryGroup_iff.mpr ⟨?_,?_⟩⟩
  · have hz : star (z : ℂ) * (z : ℂ) = 1 := by
      rw [Complex.star_def, Complex.conj_mul', Circle.norm_coe]
      simp
    apply Matrix.mem_unitaryGroup_iff'.mpr
    rw [star_eq_conjTranspose, conjTranspose_smul, conjTranspose_one, smul_mul_assoc, one_mul,
      smul_smul, hz, one_smul]
  · rw [det_smul, Fintype.card_fin, ← Circle.coe_pow, h, Circle.coe_one, det_one, one_mul]

theorem scalar_apply (z : Circle) (h : z ^ n = 1) (B : SU n) :
    (scalar z h * B).val = (z : ℂ) • B.val := by
  change ((z : ℂ) • (1 : Matrix (Fin n) (Fin n) ℂ)) * B.val = _
  rw [smul_mul_assoc, one_mul]

/-- A diagonal matrix used to correct the determinant. -/
def factor (k : Fin n) (z : ℂ) := Matrix.diagonal (fun i ↦ if i = k then star z else 1)

theorem factor_unitary (k : Fin n) {z : ℂ} (h : z ∈ unitary ℂ) :
    factor k z ∈ Matrix.unitaryGroup (Fin n) ℂ := by
  apply Matrix.mem_unitaryGroup_iff'.mpr
  rw [factor, star_eq_conjTranspose, diagonal_conjTranspose, diagonal_mul_diagonal]
  rw [diagonal_eq_one]
  funext i
  by_cases hi : i = k
  · simpa [hi] using h.2
  · simp [hi]

theorem factor_det (k : Fin n) (z : ℂ) : (factor k z).det = star z := by
  rw [factor, det_diagonal]
  simp

/-- Correct one row to obtain a special unitary matrix. -/
def correct (k : Fin n) (A : Matrix (Fin n) (Fin n) ℂ)
    (h : A ∈ Matrix.unitaryGroup (Fin n) ℂ) : SU n := by
  have hd := Matrix.det_of_mem_unitary h
  refine ⟨factor k A.det * A, Matrix.mem_specialUnitaryGroup_iff.mpr
    ⟨(Matrix.unitaryGroup _ _).mul_mem (factor_unitary k hd) h,?_⟩⟩
  rw [det_mul, factor_det, hd.1]

theorem continuous_correct {X : Type} [TopologicalSpace X] (k : Fin n)
    {A : X → Matrix (Fin n) (Fin n) ℂ} (ha : Continuous A)
    (h : ∀ x, A x ∈ Matrix.unitaryGroup (Fin n) ℂ) :
    Continuous (fun x ↦ correct k (A x) (h x)) := by
  have hf : Continuous (fun x ↦ factor k (A x).det) :=
    (continuous_pi fun i ↦ ha.matrix_det.star.if_const (i = k) continuous_const).matrix_diagonal
  exact (hf.mul ha).subtype_mk _

theorem correct_equiv (k : Fin n) (z : Circle) (hz : z ^ n = 1)
    {A B : Matrix (Fin n) (Fin n) ℂ} (hA : A ∈ Matrix.unitaryGroup (Fin n) ℂ)
    (hB : B ∈ Matrix.unitaryGroup (Fin n) ℂ) (he : B = (z : ℂ) • A) :
    correct k B hB = scalar z hz * correct k A hA := by
  apply Subtype.ext
  rw [scalar_apply]
  change factor k B.det * B = (z : ℂ) • (factor k A.det * A)
  rw [he, det_smul, Fintype.card_fin, ← Circle.coe_pow, hz, Circle.coe_one, one_mul,
    mul_smul_comm]

end SU

end TopologyByExample.MaltsevCompact.K
