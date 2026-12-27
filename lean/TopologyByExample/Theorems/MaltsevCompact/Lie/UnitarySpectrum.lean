/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.MaltsevCompact.Lie.Cayley

/-!
# Diagonalizing a unitary using a Hermitian matrix

In an eigenbasis of the Hermitian Cayley transform the off-diagonal
entries of the unitary vanish: each is annihilated by a scalar with
imaginary part one. This yields a diagonalization with circle-valued
diagonal.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.MaltsevCompact.Lie

open Matrix NormedSpace
open scoped Matrix.Norms.Frobenius

variable {ι : Type} [Fintype ι] [DecidableEq ι]

theorem byUnitary_add (U : unitaryGroup ι ℂ) (A B : Mat ι) :
    byUnitary U (A + B) = byUnitary U A + byUnitary U B := by
  rw [byUnitary, mul_add, add_mul]
  rfl

theorem byUnitary_sub (U : unitaryGroup ι ℂ) (A B : Mat ι) :
    byUnitary U (A - B) = byUnitary U A - byUnitary U B := by
  rw [byUnitary, mul_sub, sub_mul]
  rfl

theorem byUnitary_one (U : unitaryGroup ι ℂ) :
    byUnitary U 1 = 1 := by rw [byUnitary, mul_one, unitary_right]

theorem byUnitary_comp (U V : unitaryGroup ι ℂ) (A : Mat ι) :
    byUnitary (U * V) A = byUnitary U (byUnitary V A) := by
  change U.val * V.val * A * (U.val * V.val)ᴴ = _
  rw [byUnitary, byUnitary, conjTranspose_mul]
  simp only [mul_assoc]

theorem byUnitary_hermitian (U : unitaryGroup ι ℂ) {A : Mat ι} (ha : A.IsHermitian) :
    (byUnitary U A).IsHermitian := by
  rw [IsHermitian, byUnitary_adj, ha.eq]

private theorem diagonal_cayley {z : ℂ} {d : ι → ℝ} {B : Mat ι}
    (h : Matrix.diagonal (fun i ↦ (d i : ℂ)) * (z • (1 : Mat ι) - B) =
      Complex.I • (z • (1 : Mat ι) + B)) :
    ∃ f : ι → ℂ, B = Matrix.diagonal f := by
  refine ⟨fun i ↦ B i i,?_⟩
  ext i j
  by_cases he : i = j
  · subst j
    rw [diagonal_apply_eq]
  have e := congrArg (fun A : Mat ι ↦ A i j) h
  simp only [diagonal_mul, Matrix.sub_apply, Matrix.add_apply, Matrix.smul_apply,
    Matrix.one_apply_ne he, mul_zero, zero_sub, zero_add, smul_eq_mul, mul_neg] at e
  have hn : (d i : ℂ) + Complex.I ≠ 0 := by
    intro h'
    have := congrArg Complex.im h'
    simp at this
  rw [diagonal_apply_ne _ he]
  have h₀ : ((d i : ℂ) + Complex.I) * B i j = 0 := by rw [add_mul,← e, add_neg_cancel]
  exact (mul_eq_zero.mp h₀).resolve_left hn

theorem unitary_spectrum (U : unitaryGroup ι ℂ) :
    ∃ (P : unitaryGroup ι ℂ) (f : ι → ℂ),
      U.val = byUnitary P (Matrix.diagonal f) ∧ ∀ i, ‖f i‖ = 1 := by
  obtain ⟨z, X, hx, e⟩ := cayley_unitary U
  obtain ⟨P, d, rfl⟩ := hermitian_spectrum hx
  have he := congrArg (byUnitary P⁻¹) e
  rw [byUnitary_mul, byUnitary_symm, byUnitary_sub, byUnitary_smul, byUnitary_one,
    byUnitary_smul, byUnitary_add, byUnitary_smul, byUnitary_one] at he
  obtain ⟨f, hf⟩ := diagonal_cayley he
  refine ⟨P, f, (byUnitary_inv P _).symm.trans (congrArg _ hf), fun i ↦ ?_⟩
  have hl := congrArg (byUnitary P⁻¹) (unitary_left U)
  rw [byUnitary_mul,← byUnitary_adj, hf, byUnitary_one, diagonal_conjTranspose,
    diagonal_mul_diagonal, diagonal_eq_one] at hl
  have hh : star (f i) * f i = 1 := congrFun hl i
  have h₁ : ‖f i‖ ^ 2 = 1 := by
    simpa only [sq, norm_mul, norm_star, norm_one] using congrArg norm hh
  exact (sq_eq_one_iff.mp h₁).resolve_right (by
    intro e
    have h := norm_nonneg (f i)
    rw [e] at h
    norm_num at h)

end TopologyByExample.MaltsevCompact.Lie
