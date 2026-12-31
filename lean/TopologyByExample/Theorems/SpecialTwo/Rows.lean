/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SpecialTwo.Unitary

/-!
# Conjugation on two-by-two matrices

Left multiplication gives two copies of the defining action by
columns. Right multiplication by the adjoint does the same by rows,
using the determinant pairing to identify columns with dual vectors.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.SpecialTwo

open Matrix

/-- Writing a matrix by its two columns. -/
def byColumns : (Col × Col) ≃ₗ[ℂ] Mat₂ where
  toFun x := !![x.1 0, x.2 0; x.1 1, x.2 1]
  invFun X := (fun i ↦ X i 0, fun i ↦ X i 1)
  left_inv x := by ext i <;> fin_cases i <;> rfl
  right_inv X := by ext i j; fin_cases i <;> fin_cases j <;> rfl
  map_add' x y := by ext i j; fin_cases i <;> fin_cases j <;> rfl
  map_smul' z x := by ext i j; fin_cases i <;> fin_cases j <;> rfl

/-- Writing rows as duals of columns by the determinant pairing. -/
def byDualRows : (Col × Col) ≃ₗ[ℂ] Mat₂ where
  toFun x := !![-x.1 1, x.1 0; -x.2 1, x.2 0]
  invFun X := (![X 0 1, -X 0 0], ![X 1 1, -X 1 0])
  left_inv x := by ext i <;> fin_cases i <;> simp
  right_inv X := by ext i j; fin_cases i <;> fin_cases j <;> simp
  map_add' x y := by ext i j; fin_cases i <;> fin_cases j <;> simp [add_comm]
  map_smul' z x := by ext i j; fin_cases i <;> fin_cases j <;> simp

theorem defining_columns (g : SU) (x y : Col) :
    g.val * byColumns (x, y) = byColumns (g.val *ᵥ x, g.val *ᵥ y) := by
  ext i j
  fin_cases i <;> fin_cases j <;>
    simp [byColumns, Matrix.mul_apply, mulVec, dotProduct, Fin.sum_univ_two]

theorem defining_dualRows (g : SU) (x y : Col) :
    byDualRows (x, y) * g.valᴴ = byDualRows (g.val *ᵥ x, g.val *ᵥ y) := by
  rw [adjugate, adjugate_fin_two]
  ext i j
  fin_cases i <;> fin_cases j <;>
    simp [byDualRows, Matrix.mul_apply, mulVec, dotProduct, Fin.sum_univ_two] <;> ring

end TopologyByExample.SpecialTwo
