/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ClosedRetracts

/-!
# Closed retracts of factors

A retract of one factor gives a retract of a product. So if all retracts of a product of nonempty
spaces are closed, the same holds for both factors.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Topology

namespace TopologyByExample

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- Retracts of the first factor are closed when retracts of the product are. -/
theorem closedRetracts_of_prod_left [Nonempty Y] (h : ClosedRetracts (X × Y)) :
    ClosedRetracts X := by
  refine ⟨fun A f hf hA he ↦ ?_⟩
  obtain ⟨y⟩ := ‹Nonempty Y›
  have hc : IsClosed (Prod.fst ⁻¹' A : Set (X × Y)) := h.out _ (Prod.map f id)
    (hf.prodMap continuous_id) (fun p ↦ hA p.1) fun p hp ↦ Prod.ext (he hp) rfl
  exact hc.preimage (Continuous.prodMk_left y)

/-- Retracts of the second factor are closed when retracts of the product are. -/
theorem closedRetracts_of_prod_right [Nonempty X] (h : ClosedRetracts (X × Y)) :
    ClosedRetracts Y := by
  refine ⟨fun A f hf hA he ↦ ?_⟩
  obtain ⟨x⟩ := ‹Nonempty X›
  have hc : IsClosed (Prod.snd ⁻¹' A : Set (X × Y)) := h.out _ (Prod.map id f)
    (continuous_id.prodMap hf) (fun p ↦ hA p.2) fun p hp ↦ Prod.ext rfl (he hp)
  exact hc.preimage (Continuous.prodMk_right x)

end TopologyByExample
