/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.DenseSets
public import TopologyByExample.Theorems.DiscreteCovers
public import Mathlib.Topology.GDelta.Basic
import Mathlib.Tactic.TypeStar

/-!
# A discrete cover of a meagre nodec space

The nowhere dense sets in a meagre cover are already closed and discrete.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set

namespace TopologyByExample

/-- A meagre nodec space is a countable union of closed discrete subspaces. -/
theorem NodecSpace.sigmaClosedDiscrete {X : Type*} [TopologicalSpace X] (h : NodecSpace X)
    (hm : ¬ ¬ IsMeagre (univ : Set X)) : SigmaClosedDiscreteSpace X := by
  obtain ⟨S, hS, hc, hu⟩ := isMeagre_iff_eq_countable_union_isNowhereDense.mp (not_not.mp hm)
  obtain ⟨U, hU⟩ := (hc.insert ∅).exists_eq_range (insert_nonempty _ _)
  refine ⟨U, ?_, fun n ↦ ?_⟩
  · rw [← sUnion_range, ← hU, sUnion_insert, empty_union, ← hu]
  · have hn : U n ∈ insert ∅ S := hU.symm ▸ mem_range_self n
    have hd : IsNowhereDense (U n) := by
      rcases hn with h0 | hn
      · rw [h0]
        exact isNowhereDense_empty
      exact hS _ hn
    exact ⟨h _ hd, NodecSpace.iff_discrete.mp h _ hd⟩

end TopologyByExample
