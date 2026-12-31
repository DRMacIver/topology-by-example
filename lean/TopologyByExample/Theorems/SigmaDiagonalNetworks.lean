/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.LindelofSigmaDiagonal
import TopologyByExample.Theorems.PerfectDiagonal

/-!
# A countable network from a Gδ diagonal in a Lindelöf Σ-space

The closed sets separating ordered pairs already satisfy the closure
condition for converting a network modulo compact sets into a network.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set

namespace TopologyByExample

/-- A Lindelöf Σ-space with a Gδ diagonal has a countable network. -/
theorem LindelofSigma.countableNetwork_of_gdeltaDiagonal {X : Type*} [TopologicalSpace X]
    (h : LindelofSigma X) (hd : IsGδ (diagonal X)) : CountableNetwork X := by
  have : LindelofSpace X := h.lindelof
  obtain ⟨S, hs, hc, he⟩ := GDeltaSpace.closed_separating hd
  have hsep : ∀ x y : X, x ≠ y → ∃ U ∈ S, x ∈ U ∧ y ∉ closure U := by
    intro x y hne
    obtain ⟨U, hu, hx, hy⟩ := he x y hne
    exact ⟨U, hu, hx, by rwa [(hc U hu).closure_eq]⟩
  obtain ⟨N, hn, hN⟩ := h.exists_network hsep
  exact ⟨⟨_, (hn.prod (countable_ofPred_finite_subset hs)).image _, hN⟩⟩

end TopologyByExample
