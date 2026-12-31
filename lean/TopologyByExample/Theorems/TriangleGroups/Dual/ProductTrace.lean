/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.TriangleGroups.Dual.FirstBlocks
public import TopologyByExample.Theorems.TriangleGroups.Dual.ProductLabels
import Mathlib.Tactic.Ring

/-!
# Multiplication of the surface traces

Write the five traces in total degrees as nine terms, then collect
them as the product of two alternating sums.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Function

namespace TopologyByExample.TriangleGroups.Dual.Product

open Labels

variable {t u : Signature} (K : Subgroup t.D) (J : Subgroup u.D) [K.FiniteIndex] [J.FiniteIndex]
  (F₀ : Module.End ℤ (Ch (Vertex t))) (F₁ : Module.End ℤ (Ch (Edge t)))
  (F₂ : Module.End ℤ (Ch t.W))

/-- The diagonal on the direct product complex in degree n. -/
def degreeTrace (n : ℕ) := (productLabels K J n).trace (firstMap u F₀ F₁ F₂ n)

theorem product_trace :
    degreeTrace K J F₀ F₁ F₂ 0 - degreeTrace K J F₀ F₁ F₂ 1 +
      degreeTrace K J F₀ F₁ F₂ 2 - degreeTrace K J F₀ F₁ F₂ 3 + degreeTrace K J F₀ F₁ F₂ 4 =
    surfaceTrace K F₀ F₁ F₂ * surfaceTrace J LinearMap.id LinearMap.id LinearMap.id := by
  have h₀ : T₀ u F₀ = tensorId (Vertex u) F₀ := rfl
  have h₄ : T₄ u F₂ = tensorId u.W F₂ := rfl
  simp only [degreeTrace, productLabels, firstMap, h₀, T₁_eq, T₂_eq, T₃_eq, h₄, trace_eq]
  simp only [move, trace_sum, trace_pair]
  ring

end TopologyByExample.TriangleGroups.Dual.Product
