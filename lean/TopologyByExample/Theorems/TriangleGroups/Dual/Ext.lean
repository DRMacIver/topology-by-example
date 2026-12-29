/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.TriangleGroups.Dual.Products

/-!
# Testing linear maps on pure chains

A map in any of the five degrees is determined by its values on
the products of chains in the corresponding bidegrees.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.TriangleGroups.Dual.Product

variable {t u : Signature} {M : Type*} [AddCommGroup M]

theorem ext₀ {f g : Ch (C₀ t u) →ₗ[ℤ] M}
    (h : ∀ x y, f (p00 t u x y) = g (p00 t u x y)) : f = g := by
  apply on_atoms
  rintro ⟨a, b⟩
  simpa only [p00, box_atom] using h (atom a) (atom b)

theorem ext₁ {f g : Ch (C₁ t u) →ₗ[ℤ] M}
    (h : ∀ x y, f (p10 t u x y) = g (p10 t u x y))
    (k : ∀ x y, f (p01 t u x y) = g (p01 t u x y)) : f = g := by
  apply on_atoms
  rintro (⟨a, b⟩ | ⟨a, b⟩)
  · simpa only [p10, box_atom] using h (atom a) (atom b)
  · simpa only [p01, box_atom] using k (atom a) (atom b)

theorem ext₂ {f g : Ch (C₂ t u) →ₗ[ℤ] M}
    (h : ∀ x y, f (p20 t u x y) = g (p20 t u x y))
    (k : ∀ x y, f (p11 t u x y) = g (p11 t u x y))
    (l : ∀ x y, f (p02 t u x y) = g (p02 t u x y)) : f = g := by
  apply on_atoms
  rintro (⟨a, b⟩ | ⟨a, b⟩ | ⟨a, b⟩)
  · simpa only [p20, box_atom] using h (atom a) (atom b)
  · simpa only [p11, box_atom] using k (atom a) (atom b)
  · simpa only [p02, box_atom] using l (atom a) (atom b)

theorem ext₃ {f g : Ch (C₃ t u) →ₗ[ℤ] M}
    (h : ∀ x y, f (p21 t u x y) = g (p21 t u x y))
    (k : ∀ x y, f (p12 t u x y) = g (p12 t u x y)) : f = g := by
  apply on_atoms
  rintro (⟨a, b⟩ | ⟨a, b⟩)
  · simpa only [p21, box_atom] using h (atom a) (atom b)
  · simpa only [p12, box_atom] using k (atom a) (atom b)

theorem ext₄ {f g : Ch (C₄ t u) →ₗ[ℤ] M}
    (h : ∀ x y, f (p22 t u x y) = g (p22 t u x y)) : f = g := by
  apply on_atoms
  rintro ⟨a, b⟩
  simpa only [p22, box_atom] using h (atom a) (atom b)

end TopologyByExample.TriangleGroups.Dual.Product
