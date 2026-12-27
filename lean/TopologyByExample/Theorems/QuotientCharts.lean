/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Constructions

/-!
# The regular part of a quotient

An open set consisting of singleton fibres of a quotient map
gives an open chart in the quotient. It need not be a component,
and the quotient need not be Hausdorff.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Topology

namespace TopologyByExample

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y] {q : X → Y} {U : Set X}

/-- Restrict a quotient map to an open set of singleton fibres. -/
theorem isOpenEmbedding_of_unique_preimages (hq : IsQuotientMap q) (hu : IsOpen U)
    (he : ∀ x ∈ U, ∀ y, q x = q y → x = y) :
    IsOpenEmbedding (fun x : U ↦ q x.val) := by
  refine IsOpenEmbedding.of_continuous_injective_isOpenMap
    (hq.continuous.comp continuous_subtypeVal)
    (fun x y h ↦ Subtype.ext (he x.val x.property y.val h)) ?_
  intro S hs
  rw [← hq.isOpen_preimage]
  have h : q ⁻¹' ((fun x : U ↦ q x.val) '' S) = Subtype.val '' S := by
    ext y
    constructor
    · rintro ⟨x, hx, hy⟩
      exact ⟨x, hx, he x.val x.property y hy⟩
    · rintro ⟨x, hx, rfl⟩
      exact ⟨x, hx, rfl⟩
  rw [h]
  exact hu.isOpenEmbedding_subtypeVal.isOpenMap S hs

end TopologyByExample
