/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.DenseSets
public import TopologyByExample.Theorems.MetaLindelofPoints
public import TopologyByExample.Theorems.NetworkExtent

/-!
# The closed point test in T₁⁄₂ spaces

A point which is not closed specialises to a different point. That point
cannot be open, so it must be closed. This gives countability tests for
covers and networks under weak separation.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.THalfSpace

variable {X : Type*} [TopologicalSpace X]

/-- Every singleton closure in a T₁⁄₂ space contains a closed point. -/
theorem closedPoint (h : THalfSpace X) (x : X) :
    ∃ y ∈ closure ({x} : Set X), IsClosed ({y} : Set X) := by
  by_cases hx : IsClosed ({x} : Set X)
  · exact ⟨x, subset_closure (mem_singleton x), hx⟩
  obtain ⟨y, hy, hne⟩ := not_subset.mp fun hs ↦ hx (isClosed_of_closure_subset hs)
  exact ⟨y, hy, (h y).resolve_left fun ho ↦
    hne ((specializes_iff_mem_closure.mpr hy).mem_open ho (mem_singleton y)).symm⟩

private theorem test (h : THalfSpace X) (x : X) :
    ∃ y ∈ closure ({x} : Set X), IsClosed ({y} : Set X) ∨ y ∈ (∅ : Set X) := by
  obtain ⟨y, hy, hc⟩ := h.closedPoint x
  exact ⟨y, hy, .inl hc⟩

/-- Limit point compactness suffices for countable compactness under T₁⁄₂. -/
theorem countablyCompact (h : THalfSpace X)
    (hl : ∀ s : Set X, s.Infinite → ∃ x, AccPt x (𝓟 s)) : CountablyCompactSpace X :=
  countablyCompact_of_limitPointCompact_closedPoints finite_empty (test h) hl

/-- A meta-Lindelöf T₁⁄₂ space of countable extent is Lindelöf. -/
theorem lindelof [MetaLindelofSpace X] (h : THalfSpace X)
    (he : ∀ s : Set X, ¬s.Countable → ∃ x, AccPt x (𝓟 s)) : LindelofSpace X :=
  lindelof_of_meta_countableExtent_closedPoints countable_empty (test h) he

/-- A σ-locally finite network is countable under T₁⁄₂ and countable extent. -/
theorem countableNetwork [SigmaLocallyFiniteNetwork X] (h : THalfSpace X)
    (he : ∀ s : Set X, ¬s.Countable → ∃ x, AccPt x (𝓟 s)) : CountableNetwork X :=
  SigmaLocallyFiniteNetwork.countable_of_closedPoints countable_empty (test h) he

end TopologyByExample.THalfSpace
