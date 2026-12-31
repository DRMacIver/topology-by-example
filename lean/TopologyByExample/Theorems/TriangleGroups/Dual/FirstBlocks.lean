/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.TriangleGroups.Dual.FirstMap
public import TopologyByExample.Theorems.TriangleGroups.Dual.BlockTrace

/-!
# The tensor in block form

The components of the tensor map in the middle three degrees are
block sums with respect to the splitting by bidegree.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Function

namespace TopologyByExample.TriangleGroups.Dual.Product

open Labels

variable {t : Signature} (u : Signature)
  (F₀ : Module.End ℤ (Ch (Vertex t))) (F₁ : Module.End ℤ (Ch (Edge t)))
  (F₂ : Module.End ℤ (Ch t.W))

private theorem push_box {A B S T : Type} (f : A → B) (i : S → T → A) (x : Ch S) (y : Ch T) :
    push f (box i x y) = box (fun s t ↦ f (i s t)) x y :=
  box_apply i _ _ (fun _ _ ↦ by simp) x y

theorem T₁_eq : T₁ u F₀ F₁ = block (tensorId (Vertex u) F₁) (tensorId (Edge u) F₀) := by
  apply on_atoms
  rintro (x | x) <;> simp [T₁, map₁, p10, p01, block, tensorId, push_box]

theorem T₂_eq : T₂ u F₀ F₁ F₂ = block (tensorId (Vertex u) F₂)
    (block (tensorId (Edge u) F₁) (tensorId u.W F₀)) := by
  apply on_atoms
  rintro (x | x | x) <;> simp [T₂, map₂, p20, p11, p02, block, tensorId, push_box]

theorem T₃_eq : T₃ u F₁ F₂ = block (tensorId (Edge u) F₂) (tensorId u.W F₁) := by
  apply on_atoms
  rintro (x | x) <;> simp [T₃, map₃, p21, p12, block, tensorId, push_box]

end TopologyByExample.TriangleGroups.Dual.Product
