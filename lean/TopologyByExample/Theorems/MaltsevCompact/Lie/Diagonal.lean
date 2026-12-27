/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.MaltsevCompact.Lie.Spectral

/-!
# Functional calculus for diagonalizable matrices

Conjugate to a fixed unitary basis. A matrix commutes with a diagonal
matrix exactly when its off-block entries vanish. This condition
persists after applying any function to the diagonal.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.MaltsevCompact.Lie

open Matrix NormedSpace
open scoped Matrix.Norms.Frobenius

variable {ι : Type} [Fintype ι] [DecidableEq ι]

theorem byUnitary_mul (U : unitaryGroup ι ℂ) (A B : Mat ι) :
    byUnitary U (A * B) = byUnitary U A * byUnitary U B := by
  calc
    _ = (byUnitary U A * U.val) * B * U.valᴴ := by
      rw [byUnitary_left, mul_assoc U.val A]; rfl
    _ = _ := by rw [mul_assoc (byUnitary U A), mul_assoc (byUnitary U A)]; rfl

theorem byUnitary_adj (U : unitaryGroup ι ℂ) (A : Mat ι) :
    (byUnitary U A)ᴴ = byUnitary U Aᴴ := by
  rw [byUnitary, byUnitary, conjTranspose_mul, conjTranspose_mul,
    conjTranspose_conjTranspose, mul_assoc]

theorem byUnitary_symm (U : unitaryGroup ι ℂ) (A : Mat ι) :
    byUnitary U⁻¹ (byUnitary U A) = A := by
  change U.valᴴ * (U.val * A * U.valᴴ) * U.valᴴᴴ = A
  rw [conjTranspose_conjTranspose,← mul_assoc,← mul_assoc, unitary_left, one_mul,
    mul_assoc, unitary_left, mul_one]

theorem byUnitary_inv (U : unitaryGroup ι ℂ) (A : Mat ι) :
    byUnitary U (byUnitary U⁻¹ A) = A := by
  simpa using byUnitary_symm U⁻¹ A

theorem byUnitary_injective (U : unitaryGroup ι ℂ) : Injective (byUnitary U) :=
  LeftInverse.injective (byUnitary_symm U)

theorem byUnitary_commute (U : unitaryGroup ι ℂ) {A B : Mat ι} :
    Commute (byUnitary U A) (byUnitary U B) ↔ Commute A B := by
  change byUnitary U A * byUnitary U B = byUnitary U B * byUnitary U A ↔ A * B = B * A
  rw [← byUnitary_mul,← byUnitary_mul, (byUnitary_injective U).eq_iff]

theorem commute_diagonal_iff {A : Mat ι} {d : ι → ℂ} :
    Commute (diagonal d) A ↔ ∀ i j, d i ≠ d j → A i j = 0 := by
  constructor
  · intro h i j hij
    have he := congrArg (fun M : Mat ι ↦ M i j) h.eq
    simp only [diagonal_mul, mul_diagonal] at he
    exact Classical.byContradiction fun hn ↦ hij (mul_right_cancel₀ hn
      (he.trans (mul_comm _ _)))
  · intro h
    change diagonal d * A = A * diagonal d
    ext i j
    rw [diagonal_mul, mul_diagonal]
    by_cases he : d i = d j
    · rw [he, mul_comm]
    · rw [h i j he, zero_mul, mul_zero]

theorem commute_spectral {U : unitaryGroup ι ℂ} {A : Mat ι} {d : ι → ℂ}
    (h : Commute (byUnitary U (diagonal d)) A) {f : ι → ℂ}
    (hf : ∀ i j, d i = d j → f i = f j) :
    Commute (byUnitary U (diagonal f)) A := by
  rw [← byUnitary_inv U A, byUnitary_commute, commute_diagonal_iff] at h ⊢
  exact fun i j hij ↦ h i j (mt (hf i j) hij)

end TopologyByExample.MaltsevCompact.Lie
