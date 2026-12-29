/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.TriangleGroups.Dual.Pieces
public import TopologyByExample.Theorems.TriangleGroups.Dual.Ext
import Mathlib.Tactic.Abel

/-!
# The differential on the product

Use the tensor product differential, with the sign on the second
summand determined by the dimension of the first factor.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.TriangleGroups.Dual.Product

variable (t u : Signature)

/-- The boundary on product edges. -/
def D₁ : Ch (C₁ t u) →ₗ[ℤ] Ch (C₀ t u) :=
  map₁ (left (d₁ t) (p00 t u)) (right (d₁ u) (p00 t u))

/-- The boundary on triangles and squares. -/
def D₂ : Ch (C₂ t u) →ₗ[ℤ] Ch (C₁ t u) :=
  map₂ (left (d₂ t) (p10 t u))
    (left (d₁ t) (p01 t u) - right (d₁ u) (p10 t u)) (right (d₂ u) (p01 t u))

/-- The boundary on triangular prisms. -/
def D₃ : Ch (C₃ t u) →ₗ[ℤ] Ch (C₂ t u) :=
  map₃ (left (d₂ t) (p11 t u) + right (d₁ u) (p20 t u))
    (left (d₁ t) (p02 t u) - right (d₂ u) (p11 t u))

/-- The boundary on products of triangles. -/
def D₄ : Ch (C₄ t u) →ₗ[ℤ] Ch (C₃ t u) :=
  map₄ (left (d₂ t) (p12 t u) + right (d₂ u) (p21 t u))

theorem aug_p00 (x y) :
    aug _ (p00 t u x y) = aug _ x * aug _ y := by
  induction x using chain_induction with
  | zero => simp
  | add a b ha hb => simp [ha, hb, add_mul]
  | term s k =>
    induction y using chain_induction with
    | zero => simp
    | add a b ha hb => rw [map_add, map_add, ha, hb, map_add, mul_add]
    | term r l =>
      simp only [map_smul, LinearMap.smul_apply, p00, box_atom, aug_atom, smul_eq_mul, mul_one]
      exact mul_comm _ _

theorem aug_D₁ : (aug _).comp (D₁ t u) = 0 := by
  apply ext₁ <;> intro x y <;> simp [D₁, aug_p00, aug_d₁]

theorem D₁_D₂ : (D₁ t u).comp (D₂ t u) = 0 := by
  apply ext₂ <;> intro x y <;> simp [D₁, D₂, d₁_d₂]

theorem D₂_D₃ : (D₂ t u).comp (D₃ t u) = 0 := by
  apply ext₃ <;> intro x y <;> simp [D₂, D₃, d₁_d₂]

theorem D₃_D₄ : (D₃ t u).comp (D₄ t u) = 0 := by
  apply ext₄
  intro x y
  simp [D₃, D₄, d₁_d₂]

end TopologyByExample.TriangleGroups.Dual.Product
