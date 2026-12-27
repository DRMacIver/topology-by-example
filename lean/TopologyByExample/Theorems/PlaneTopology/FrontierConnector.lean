/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PlaneTopology.FrontierBasic

/-!
# Joining a set through its frontier

When a preconnected set is cut down by a closed constraint, it
suffices to join the points on the frontier of the constraint
inside the remaining set. One use is deleting a point from a
plane continuum.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X] {S K T : Set X}

/-- Cutting a preconnected set down to a subset preserves
preconnectedness if the points on the frontier can still be joined
by a preconnected subset. -/
theorem isPreconnected_inter_of_frontier_subset (hs : IsPreconnected S)
    (ht : IsPreconnected T) (ht' : T ⊆ K ∩ S) (hf : frontier K ∩ S ⊆ T) :
    IsPreconnected (K ∩ S) := by
  by_cases h : S ⊆ K
  · rwa [inter_eq_self_of_subset_right h]
  obtain ⟨z, hz, hz'⟩ := Set.not_subset.mp h
  have hw := isPreconnected_sdiff_union_of_frontier_subset (D := Kᶜ) hs ht
    (by rw [frontier_compl, inter_comm]; exact hf) ⟨z, hz, Or.inl hz'⟩
  rwa [sdiff_compl, inter_comm S K, union_eq_self_of_subset_right ht'] at hw

/-- The connector need only approach every point of the frontier. -/
theorem isPreconnected_inter_of_frontier_subset_closure
    (hs : IsPreconnected S) (hk : IsClosed K)
    (ht : IsPreconnected T) (ht' : T ⊆ K ∩ S) (hf : frontier K ∩ S ⊆ closure T) :
    IsPreconnected (K ∩ S) := by
  have h : T ⊆ (K ∩ S) ∩ closure T := subset_inter ht' subset_closure
  exact isPreconnected_inter_of_frontier_subset hs
    (ht.subset_closure h inter_subset_right) inter_subset_left
    (subset_inter (inter_subset_inter_left _ hk.frontier_subset) hf)

end TopologyByExample
