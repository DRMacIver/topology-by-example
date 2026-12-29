/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.StarDiscreteClosures
public import TopologyByExample.Theorems.THalfClosedPoints

/-!
# Countable extent and point stars

Under the closed point test, countable extent bounds the size of every
locally finite family of nonempty sets. Apply this to the singleton
closures of a maximal separated set for the cover.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology

namespace TopologyByExample.StarCover.StronglyStarLindelof

variable {X : Type*} [TopologicalSpace X]

/-- Countable extent suffices when every singleton closure meets the closed
points or a fixed countable set. -/
theorem of_closedPoints {E : Set X} (he : E.Countable)
    (ht : ∀ x : X, ∃ y ∈ closure ({x} : Set X), IsClosed ({y} : Set X) ∨ y ∈ E)
    (hc : ∀ s : Set X, ¬s.Countable → ∃ x, AccPt x (𝓟 s)) : StronglyStarLindelof X := by
  intro 𝒰 ho hu
  obtain ⟨D, hd, hs⟩ := exists_separated_star hu
  exact ⟨D, countable_coe_iff.mp (countable_of_locallyFinite_of_countableExtent he ht hc
    (discrete_closures_of_separated ho hu hd).locallyFinite
    (fun d ↦ ⟨d, subset_closure (mem_singleton d.val)⟩)), hs⟩

/-- Countable extent suffices in T₁⁄₂ spaces. -/
theorem of_tHalf (h : THalfSpace X)
    (hc : ∀ s : Set X, ¬s.Countable → ∃ x, AccPt x (𝓟 s)) : StronglyStarLindelof X :=
  of_closedPoints countable_empty (fun x ↦ by
    obtain ⟨y, hy, hcl⟩ := h.closedPoint x
    exact ⟨y, hy, Or.inl hcl⟩) hc

/-- Compact singleton closures suffice for the closed point test in a T₀ space. -/
theorem of_compact_closures [T0Space X]
    (hk : ∀ x : X, IsCompact (closure ({x} : Set X)))
    (hc : ∀ s : Set X, ¬s.Countable → ∃ x, AccPt x (𝓟 s)) : StronglyStarLindelof X :=
  of_closedPoints countable_empty (fun x ↦ by
    obtain ⟨y, hy, hcl⟩ := closedPoint_of_compact_closure_singleton x (hk x)
    exact ⟨y, hy, Or.inl hcl⟩) hc

/-- Countable extent suffices in locally relatively compact T₀ spaces. -/
theorem of_locallyRelativelyCompact [T0Space X] [LocallyRelativelyCompactSpace X]
    (hc : ∀ s : Set X, ¬s.Countable → ∃ x, AccPt x (𝓟 s)) : StronglyStarLindelof X :=
  of_compact_closures isCompact_closure_singleton_of_locallyRelativelyCompact hc

end TopologyByExample.StarCover.StronglyStarLindelof
