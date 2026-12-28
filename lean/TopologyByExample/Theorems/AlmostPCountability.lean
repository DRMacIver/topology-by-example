/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.VolterraSpaces
public import TopologyByExample.Theorems.FunctionallyCountable
import Mathlib.Tactic.TypeStar

/-!
# Countable images of almost P-spaces

The interiors of the nonempty fibres of a continuous map into a space
with Gδ points witness the size of its range by a disjoint open family.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set

namespace TopologyByExample.AlmostPSpace

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- A continuous map to a space with Gδ points has countable range if the almost
P-space domain has the countable chain condition. -/
theorem countable_range (h : AlmostPSpace X)
    (hc : ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id →
      S.Countable)
    (hg : ∀ y : Y, IsGδ ({y} : Set Y)) {f : X → Y} (hf : Continuous f) :
    (range f).Countable := by
  let U (y : Y) := interior (f ⁻¹' {y})
  have hu : ∀ y ∈ range f, (U y).Nonempty := by
    rintro _ ⟨x, rfl⟩
    exact h _ ((hg _).preimage hf) ⟨x, rfl⟩
  have he {y z : Y} {x : X} (hx : x ∈ U y) (hx' : x ∈ U z) : y = z :=
    (show f x = y from interior_subset hx).symm.trans (interior_subset hx')
  refine MapsTo.countable_of_injOn (mapsTo_image U _) ?_ (hc _ ?_ ?_)
  · intro y hy z _ h'
    obtain ⟨x, hx⟩ := hu y hy
    exact he hx (h' ▸ hx)
  · rintro _ ⟨y, hy, rfl⟩
    exact ⟨isOpen_interior, hu y hy⟩
  · rintro _ ⟨y, _, rfl⟩ _ ⟨z, _, rfl⟩ hne
    exact disjoint_left.mpr fun _ hx hz ↦ hne (congrArg U (he hx hz))

/-- An almost P-space satisfying the countable chain condition is functionally countable. -/
theorem functionallyCountable (h : AlmostPSpace X)
    (hc : ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id →
      S.Countable) : FunctionallyCountable X :=
  fun _ hf ↦ h.countable_range hc IsGδ.singleton hf

end TopologyByExample.AlmostPSpace
