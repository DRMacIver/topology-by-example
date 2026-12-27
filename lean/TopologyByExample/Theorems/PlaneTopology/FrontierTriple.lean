/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PlaneTopology.FrontierBranch
public import Mathlib.Data.Set.Card

/-!
# Counting branch points by the number of components

The countability theorem for branch points can be expressed directly in
terms of the extended natural cardinality of the family of components.
This form is convenient when points are parametrised by a boundary map
and the number of components is known to agree with the size of a fibre.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set TopologicalSpace

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X] {A B K : Set X}

/-- A union of two preconnected sets has at most two components. -/
theorem encard_connectedComponentIn_union_le_two (ha : IsPreconnected A)
    (hb : IsPreconnected B) :
    (connectedComponentIn (A ∪ B) '' (A ∪ B)).encard ≤ 2 := by
  have small (S : Set X) (hs : IsPreconnected S) (hs' : S ⊆ A ∪ B) :
      (connectedComponentIn (A ∪ B) '' S).encard ≤ 1 := by
    rw [encard_le_one_iff_subsingleton]
    rintro _ ⟨x, hx, rfl⟩ _ ⟨y, hy, rfl⟩
    exact connectedComponentIn_eq (hs.subset_connectedComponentIn hx hs' hy)
  rw [image_union, ← one_add_one_eq_two]
  exact (encard_union_le _ _).trans (add_le_add (small A ha subset_union_left)
    (small B hb subset_union_right))

/-- In a locally connected separable preconnected T₁ space, only
countably many points leave more than two components on deletion. -/
theorem countable_setOf_two_lt_encard_connectedComponentIn_sdiff_singleton
    [T1Space X] [LocallyConnectedSpace K] [SeparableSpace K] (hc : IsPreconnected K) :
    {p ∈ K | 2 < (connectedComponentIn (K \ {p}) '' (K \ {p})).encard}.Countable := by
  refine (countable_setOf_not_exists_isPreconnected_union_sdiff_singleton hc).mono ?_
  rintro p ⟨hp, h⟩
  refine ⟨hp, ?_⟩
  rintro ⟨A, B, ha, hb, he⟩
  rw [← he] at h
  exact h.not_ge (encard_connectedComponentIn_union_le_two ha hb)

end TopologyByExample
