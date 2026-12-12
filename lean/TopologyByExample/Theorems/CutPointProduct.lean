/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Operators.Product
public import TopologyByExample.Spaces.RigidCompactCombAttachment
public import TopologyByExample.Theorems.CutPoints

/-!
# Cut points in products

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

namespace TopologyByExample

/-- A product with a cut point must have a subsingleton factor. -/
theorem subsingleton_factor_of_hasCutPoint {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]
    (h : HasCutPoint (X × Y)) : Subsingleton X ∨ Subsingleton Y := by
  by_contra! hn
  let := hn.1
  let := hn.2
  obtain ⟨hx, hy⟩ := preconnectedSpace_prod_iff.mp h.toPreconnectedSpace
  obtain ⟨p, hp⟩ := h.exists_point
  exact hp (Spaces.RigidCompactCombAttachment.preconnected_punctured_product p)

end TopologyByExample
