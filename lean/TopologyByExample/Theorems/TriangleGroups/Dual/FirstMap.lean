/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.TriangleGroups.Dual.Equivariant

/-!
# Tensoring a map of triangle resolutions with the identity

The product complex has nine bidegrees. Apply the given maps on
the first coordinate, preserving the second. The boundary formulas
on the three kinds of cells in the middle degree fix all signs.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Function

namespace TopologyByExample.TriangleGroups.Dual.Product

variable {t : Signature} (u : Signature)
  (F₀ : Module.End ℤ (Ch (Vertex t))) (F₁ : Module.End ℤ (Ch (Edge t)))
  (F₂ : Module.End ℤ (Ch t.W))

/-- The tensor in total degree zero. -/
def T₀ : Module.End ℤ (Ch (C₀ t u)) := map₀ (left F₀ (p00 t u))

/-- The tensor in total degree one. -/
def T₁ : Module.End ℤ (Ch (C₁ t u)) :=
  map₁ (left F₁ (p10 t u)) (left F₀ (p01 t u))

/-- The tensor in total degree two. -/
def T₂ : Module.End ℤ (Ch (C₂ t u)) :=
  map₂ (left F₂ (p20 t u)) (left F₁ (p11 t u)) (left F₀ (p02 t u))

/-- The tensor in total degree three. -/
def T₃ : Module.End ℤ (Ch (C₃ t u)) :=
  map₃ (left F₂ (p21 t u)) (left F₁ (p12 t u))

/-- The tensor in total degree four. -/
def T₄ : Module.End ℤ (Ch (C₄ t u)) := map₄ (left F₂ (p22 t u))

/-- Tensor an endomorphism with the identity on the second resolution. -/
def firstMap : ∀ n, Module.End ℤ (Ch (Cells t u n))
  | 0 => T₀ u F₀
  | 1 => T₁ u F₀ F₁
  | 2 => T₂ u F₀ F₁ F₂
  | 3 => T₃ u F₁ F₂
  | 4 => T₄ u F₂
  | _ + 5 => 0

theorem firstMap_aug (ha : (aug _).comp F₀ = aug _) :
    (aug _).comp (firstMap u F₀ F₁ F₂ 0) = aug _ := by
  have h x : aug _ (F₀ x) = aug _ x := DFunLike.congr_fun ha x
  apply ext₀
  intro x y
  simp [firstMap, T₀, aug_p00, h]

theorem firstMap_chain (h₁ : (d₁ t).comp F₁ = F₀.comp (d₁ t))
    (h₂ : (d₂ t).comp F₂ = F₁.comp (d₂ t)) (n : ℕ) :
    (boundary t u n).comp (firstMap u F₀ F₁ F₂ (n + 1)) =
      (firstMap u F₀ F₁ F₂ n).comp (boundary t u n) := by
  have h x : d₁ t (F₁ x) = F₀ (d₁ t x) := DFunLike.congr_fun h₁ x
  have k x : d₂ t (F₂ x) = F₁ (d₂ t x) := DFunLike.congr_fun h₂ x
  match n with
  | 0 => apply ext₁ <;> intro x y <;> simp [boundary, firstMap, T₀, T₁, D₁, h]
  | 1 => apply ext₂ <;> intro x y <;> simp [boundary, firstMap, T₁, T₂, D₂, h, k]
  | 2 => apply ext₃ <;> intro x y <;> simp [boundary, firstMap, T₂, T₃, D₃, h, k]
  | 3 => apply ext₄; intro x y; simp [boundary, firstMap, T₃, T₄, D₄, k]
  | _ + 4 => simp [boundary]

end TopologyByExample.TriangleGroups.Dual.Product
