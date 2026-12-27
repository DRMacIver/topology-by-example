/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.MaltsevCompact.Lie.UnitaryLog

/-!
# Matching the diagonal phases of two logarithms

The transition matrix between two unitary eigenbases intertwines
the two diagonal matrices. A nonzero term of its determinant supplies
a permutation matching all diagonal entries. Reindexing the columns
of the first basis accordingly aligns the two lists.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.MaltsevCompact.Lie

open Matrix NormedSpace
open scoped Matrix.Norms.Frobenius

variable {ι : Type} [Fintype ι] [DecidableEq ι]

/-- Reorder the columns of a unitary basis. -/
def reorder (P : unitaryGroup ι ℂ) (σ : Equiv.Perm ι) : unitaryGroup ι ℂ := by
  refine ⟨P.val.submatrix id σ, Matrix.mem_unitaryGroup_iff.mpr ?_⟩
  rw [star_eq_conjTranspose, conjTranspose_submatrix, submatrix_mul_equiv,
    unitary_right, submatrix_id_id]

theorem reorder_diag (P : unitaryGroup ι ℂ) (σ : Equiv.Perm ι) (d : ι → ℂ) :
    byUnitary (reorder P σ) (Matrix.diagonal (d ∘ σ)) = byUnitary P (Matrix.diagonal d) := by
  change P.val.submatrix id σ * Matrix.diagonal (d ∘ σ) * (P.val.submatrix id σ)ᴴ = _
  rw [← submatrix_diagonal_equiv, conjTranspose_submatrix,
    submatrix_mul_equiv, submatrix_mul_equiv, submatrix_id_id]
  rfl

theorem nonzero_permutation (P : unitaryGroup ι ℂ) :
    ∃ σ : Equiv.Perm ι, ∀ i, P.val (σ i) i ≠ 0 := by
  by_contra! h
  have hz : P.val.det = 0 := by
    rw [det_apply']
    refine Finset.sum_eq_zero fun σ _ ↦ ?_
    obtain ⟨i, hi⟩ := h σ
    rw [Finset.prod_eq_zero (f := fun j ↦ P.val (σ j) j) (Finset.mem_univ i) hi, mul_zero]
  have e := congrArg Matrix.det (unitary_left P)
  rw [det_mul, hz, mul_zero, det_one] at e
  exact zero_ne_one e

theorem matching {P Q : unitaryGroup ι ℂ} {d e : ι → ℂ}
    (h : byUnitary P (Matrix.diagonal d) = byUnitary Q (Matrix.diagonal e)) :
    ∃ σ : Equiv.Perm ι, ∀ i, d (σ i) = e i := by
  let V := P⁻¹ * Q
  have h₁ : Matrix.diagonal d = byUnitary V (Matrix.diagonal e) := by
    unfold V
    rw [byUnitary_comp,← h, byUnitary_symm]
  have h₂ : Matrix.diagonal d * V.val = V.val * Matrix.diagonal e := by
    rw [h₁, byUnitary_left]
  obtain ⟨σ, hσ⟩ := nonzero_permutation V
  refine ⟨σ, fun i ↦ mul_right_cancel₀ (hσ i) ?_⟩
  have he := congrArg (fun A : Mat ι ↦ A (σ i) i) h₂
  simp only [diagonal_mul, mul_diagonal] at he
  exact he.trans (mul_comm _ _)

theorem match_logs {X : Mat ι} (hx : X.IsHermitian) {Q : unitaryGroup ι ℂ} {a : ι → ℝ}
    (he : rotation X = rotation (byUnitary Q (realDiag a))) :
    ∃ (P : unitaryGroup ι ℂ) (b : ι → ℝ),
      X = byUnitary P (realDiag b) ∧
      ∀ i, Complex.exp (period * b i) = Complex.exp (period * a i) := by
  obtain ⟨P, d, hd⟩ := hermitian_spectrum hx
  rw [hd, rotation_byUnitary, rotation_byUnitary, realDiag,
    rotation_diagonal, rotation_diagonal] at he
  obtain ⟨σ, hσ⟩ := matching he
  exact ⟨reorder P σ, d ∘ σ, hd.trans
    (reorder_diag P σ (fun i ↦ (d i : ℂ))).symm, hσ⟩

end TopologyByExample.MaltsevCompact.Lie
