/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.TriangleGroups.Dual.FirstMap

/-!
# The twist on the product of triangle resolutions

A chain map intertwining two translations in the first factor,
tensored with the identity, intertwines product translations with
the same second component.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Function

namespace TopologyByExample.TriangleGroups.Dual.Product

variable {t : Signature} (u : Signature)
  (F₀ : Module.End ℤ (Ch (Vertex t))) (F₁ : Module.End ℤ (Ch (Edge t)))
  (F₂ : Module.End ℤ (Ch t.W))

theorem firstMap_move (a b : t.D) (c : u.D)
    (h₀ : F₀.comp (push (tr₀ a)) = (push (tr₀ b)).comp F₀)
    (h₁ : F₁.comp (push (tr₁ a)) = (push (tr₁ b)).comp F₁)
    (h₂ : F₂.comp (push (tr₂ a)) = (push (tr₂ b)).comp F₂) (n : ℕ) :
    (firstMap u F₀ F₁ F₂ n).comp (push (move a c n)) =
      (push (move b c n)).comp (firstMap u F₀ F₁ F₂ n) := by
  have h x : F₀ (push (tr₀ a) x) = push (tr₀ b) (F₀ x) := DFunLike.congr_fun h₀ x
  have k x : F₁ (push (tr₁ a) x) = push (tr₁ b) (F₁ x) := DFunLike.congr_fun h₁ x
  have l x : F₂ (push (tr₂ a) x) = push (tr₂ b) (F₂ x) := DFunLike.congr_fun h₂ x
  match n with
  | 0 =>
    change (T₀ u F₀).comp (L₀ a c) = (L₀ b c).comp (T₀ u F₀)
    apply ext₀
    intro x y
    simp [T₀, h]
  | 1 =>
    change (T₁ u F₀ F₁).comp (L₁ a c) = (L₁ b c).comp (T₁ u F₀ F₁)
    apply ext₁ <;> intro x y <;> simp [T₁, h, k]
  | 2 =>
    change (T₂ u F₀ F₁ F₂).comp (L₂ a c) = (L₂ b c).comp (T₂ u F₀ F₁ F₂)
    apply ext₂ <;> intro x y <;> simp [T₂, h, k, l]
  | 3 =>
    change (T₃ u F₁ F₂).comp (L₃ a c) = (L₃ b c).comp (T₃ u F₁ F₂)
    apply ext₃ <;> intro x y <;> simp [T₃, k, l]
  | 4 =>
    change (T₄ u F₂).comp (L₄ a c) = (L₄ b c).comp (T₄ u F₂)
    apply ext₄
    intro x y
    simp [T₄, l]
  | _ + 5 => simp [firstMap]

end TopologyByExample.TriangleGroups.Dual.Product
