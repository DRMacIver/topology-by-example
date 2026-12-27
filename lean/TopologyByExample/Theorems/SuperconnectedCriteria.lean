/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ClosureIntersections
import Mathlib.Tactic.TypeStar

/-!
# Ultraconnectedness and finite intersections of closures

In an ultraconnected space the nonempty closed sets are closed under
nonempty finite intersection. In particular, the closures of any finite
list of nonempty open sets meet.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Topology TopologicalSpace

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

/-- A finite family of nonempty sets in an ultraconnected space has a point in
the closure of each member, as long as the ambient space is inhabited. -/
theorem UltraconnectedSpace.inter_closures [UltraconnectedSpace X] [Nonempty X]
    (S : Set (Set X)) (hs : S.Finite) (hn : ∀ U ∈ S, U.Nonempty) :
    ∃ x, ∀ U ∈ S, x ∈ closure U := by
  induction S, hs using Set.Finite.induction_on with
  | empty => exact ⟨Classical.arbitrary X, by simp⟩
  | @insert U S _ _ ih =>
    obtain ⟨x, hx⟩ := hn U (mem_insert _ _)
    obtain ⟨y, hy⟩ := ih (fun V hv ↦ hn V (mem_insert_of_mem _ hv))
    obtain ⟨z, hxz, hyz⟩ := UltraconnectedSpace.closure_inter_closure_nonempty x y
    refine ⟨z, fun V hv ↦ ?_⟩
    rcases mem_insert_iff.mp hv with rfl | hv
    · exact closure_mono (singleton_subset_iff.mpr hx) hxz
    exact closure_minimal (singleton_subset_iff.mpr (hy V hv)) isClosed_closure hyz

/-- Ultraconnectedness implies superconnectedness. -/
theorem SuperconnectedSpace.of_ultraconnected [UltraconnectedSpace X] :
    SuperconnectedSpace X := by
  constructor
  intro S hs hm ho
  obtain ⟨U, hu⟩ := hm
  have : Nonempty X := (ho U hu).2.to_type
  exact UltraconnectedSpace.inter_closures S hs fun V hv ↦ (ho V hv).2

end TopologyByExample
