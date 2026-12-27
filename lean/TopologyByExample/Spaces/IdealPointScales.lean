/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.IdealPointKCover

/-!
# Rows testing compact sets in the ranked ideal space

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Filter Function Order

namespace TopologyByExample.IdealPoint

namespace Ranked

open RankedSupports Copies

/-- There are disjoint nonempty small rows. A compact set meets
at most countably many of them, and any countably many can be met
by one compact set. -/
theorem rows :
    ∃ R : OmegaOne → Set Index, (∀ a, (R a).Nonempty ∧ family.Small (R a)) ∧
      Pairwise (Disjoint on R) ∧
      (∀ S, family.Orthogonal S → {a | (S ∩ R a).Nonempty}.Countable) ∧
      ∀ A : Set OmegaOne, A.Countable →
        ∃ S, family.Orthogonal S ∧ ∀ a ∈ A, (S ∩ R a).Nonempty := by
  obtain ⟨P⟩ := Tree.panel
  refine ⟨fun a ↦ range (P.x a), fun a ↦ ⟨range_nonempty _, P.small_row a⟩,
    fun i j h ↦ disjoint_left.mpr ?_, fun S hs ↦ ?_, fun A ha ↦ ?_⟩
  · rintro _ ⟨n, rfl⟩ ⟨m, he⟩
    exact h (P.row_eq he.symm)
  · refine (P.countable_hits hs).mono ?_
    rintro a ⟨_, hx, n, rfl⟩
    exact ⟨n, hx⟩
  obtain ⟨S, hs, he⟩ := P.transversal ha
  refine ⟨S, hs, fun a h ↦ ?_⟩
  obtain ⟨n, hn⟩ := he a h
  exact ⟨_, hn, mem_range_self _⟩

end Ranked

end TopologyByExample.IdealPoint
