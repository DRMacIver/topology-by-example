/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.NodecSigma
public import TopologyByExample.Theorems.SigmaRothberger

/-!
# A Rothberger strategy on nodec Lindelöf Σ-spaces

In a hyperconnected open set, any open neighbourhood of one
of its points misses only points in the boundary of the neighbourhood.
Such boundaries are countable here.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample.NodecSpace

variable {X : Type*} [TopologicalSpace X]

/-- The second player wins the Rothberger game on any nodec Lindelöf Σ-space. -/
theorem strategic (h : NodecSpace X) (hl : LindelofSigma X) :
    CoverGames.Wins .point .one .history X := by
  have := hl.lindelof
  have aux (x : X) : ∃ P : Set X, IsOpen P ∧ IsPreirreducible P ∧
      (x ∈ hyperconnectedPart X → x ∈ P) ∧ (P.Nonempty → x ∈ P) := by
    by_cases hx : x ∈ hyperconnectedPart X
    · obtain ⟨P, ho, hm, hi⟩ := hx
      exact ⟨P, ho, hi, fun _ ↦ hm, fun _ ↦ hm⟩
    exact ⟨∅, isOpen_empty, isPreirreducible_empty, fun h ↦ (hx h).elim,
      fun h ↦ (not_nonempty_empty h).elim⟩
  choose P ho hi hx hm using aux
  refine hl.strategic_of_pieces ho ((h.countable_outside_part hl).mono ?_) ?_
  · exact fun x hnx hx' ↦ hnx (mem_iUnion.mpr ⟨x, hx x hx'⟩)
  intro x V hv hxv
  have hn : IsNowhereDense (frontier V) := by
    rw [← frontier_compl]
    exact isClosed_frontier.isNowhereDense_iff.mpr (interior_frontier hv.isClosed_compl)
  refine (h.countable_nowhere hn).mono fun y hy ↦ ?_
  rw [hv.frontier_eq]
  have hxy := hm x ⟨y, hy.1⟩
  have ht := subset_closure_inter_of_isPreirreducible_of_isOpen (hi x) hv ⟨x, hxy, hxv⟩ hy.1
  exact ⟨closure_mono inter_subset_right ht, hy.2⟩

end TopologyByExample.NodecSpace
