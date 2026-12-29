/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.TriangleGroups.Dual.Differential
public import TopologyByExample.Theorems.TriangleGroups.Dual.Exact
import Mathlib.Tactic.Abel

/-!
# A contraction of the product chains

If the factor homotopies contract to projections onto two chosen
vertices, use the first homotopy on the first factor, and the second
on the second factor after projecting the first.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.TriangleGroups.Dual.Product

variable {t u : Signature} (A : Contraction t) (B : Contraction u)

/-- Projection onto the chosen vertex, preserving augmentation. -/
def base (t : Signature) : Ch (Vertex t) →ₗ[ℤ] Ch (Vertex t) :=
  (aug _).smulRight (atom (origin t))

theorem base_apply (x) : base t x = aug _ x • atom (origin t) := rfl

/-- Contract chains of dimension zero. -/
def H₀ : Ch (C₀ t u) →ₗ[ℤ] Ch (C₁ t u) :=
  map₀ (left A.path (p10 t u) + left (base t) (right B.path (p01 t u)))

/-- Contract chains of dimension one. -/
def H₁ : Ch (C₁ t u) →ₗ[ℤ] Ch (C₂ t u) :=
  map₁ (left A.fill (p20 t u))
    (left A.path (p11 t u) + left (base t) (right B.fill (p02 t u)))

/-- Contract chains of dimension two. -/
def H₂ (u : Signature) : Ch (C₂ t u) →ₗ[ℤ] Ch (C₃ t u) :=
  map₂ 0 (left A.fill (p21 t u)) (left A.path (p12 t u))

/-- Contract chains of dimension three. -/
def H₃ (u : Signature) : Ch (C₃ t u) →ₗ[ℤ] Ch (C₄ t u) :=
  map₃ 0 (left A.fill (p22 t u))

theorem homotopy₀ : (D₁ t u).comp (H₀ A B) =
    LinearMap.id - (aug _).smulRight (atom (origin t, origin u)) := by
  apply ext₀
  intro x y
  have pair : p00 t u (atom (origin t)) (atom (origin u)) = atom (origin t, origin u) :=
    box_atom _ _ _
  simp [D₁, H₀, A.endpoints, B.endpoints, base_apply, aug_p00, pair, smul_sub, smul_smul]

theorem homotopy₁ : (D₂ t u).comp (H₁ A B) + (H₀ A B).comp (D₁ t u) = LinearMap.id := by
  apply ext₁ <;> intro x y <;>
    simp [D₁, D₂, H₀, H₁, A.endpoints, A.sides, B.sides, base_apply, aug_d₁, smul_sub]
  abel

theorem homotopy₂ :
    (D₃ t u).comp (H₂ A u) + (H₁ A B).comp (D₂ t u) = LinearMap.id := by
  apply ext₂ <;> intro x y <;>
    simp [D₂, D₃, H₁, H₂, A.endpoints, A.sides, A.face, B.face, base_apply, aug_d₁]
  abel

theorem homotopy₃ :
    (D₄ t u).comp (H₃ A u) + (H₂ A u).comp (D₃ t u) = LinearMap.id := by
  apply ext₃ <;> intro x y <;> simp [D₃, D₄, H₂, H₃, A.sides, A.face]

theorem homotopy₄ : (H₃ A u).comp (D₄ t u) = LinearMap.id := by
  apply ext₄
  intro x y
  simp [D₄, H₃, A.face]

end TopologyByExample.TriangleGroups.Dual.Product
