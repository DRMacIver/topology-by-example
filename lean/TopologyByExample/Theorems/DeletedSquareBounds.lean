/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.LindelofDeleted
public import TopologyByExample.Theorems.RegularDiagonal
public import TopologyByExample.Theorems.CompactHausdorffProperties

/-!
# Point separation from a Lindelöf deleted square

In a Hausdorff space, a countable family of open rectangles covering the
deleted square gives simultaneous bounds on closed pseudocharacter and size.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology Cardinal

namespace TopologyByExample.LindelofDeletedSquare

variable {X : Type*} [TopologicalSpace X] [T2Space X]

/-- The separating family isolates each point by closures. -/
theorem countableClosedPseudocharacter (h : LindelofDeletedSquare X) :
    CountableClosedPseudocharacter X := by
  obtain ⟨S, hs, ho, he⟩ := exists_separating_of_lindelof_deleted_square h
  intro x
  refine ⟨{U ∈ S | x ∈ U}, hs.mono (sep_subset _ _), fun U hu ↦
    ⟨ho U hu.1, singleton_subset_iff.mpr hu.2⟩, subset_antisymm ?_ ?_⟩
  · intro y hy
    by_contra hn
    obtain ⟨U, hu, hx, hm⟩ := he x y (Ne.symm hn)
    exact hm (mem_iInter₂.mp hy U ⟨hu, hx⟩)
  · exact singleton_subset_iff.mpr (mem_iInter₂.mpr fun _ hu ↦ subset_closure hu.2)

/-- Membership in the countable separating family distinguishes all points. -/
theorem cardinalityAtMostContinuum (h : LindelofDeletedSquare X) :
    CardinalityAtMostContinuum X := by
  obtain ⟨S, hs, -, he⟩ := exists_separating_of_lindelof_deleted_square h
  let f (x : X) : Set S := {U | x ∈ U.val}
  have hi : Function.Injective f := by
    intro x y hxy
    by_contra hn
    obtain ⟨U, hu, hx, hm⟩ := he x y hn
    have hmem : (⟨U, hu⟩ : S) ∈ f x := hx
    exact hm (subset_closure (show (⟨U, hu⟩ : S) ∈ f y from hxy ▸ hmem))
  have : Countable S := hs.to_subtype
  refine (mk_le_of_injective hi).trans ?_
  rw [mk_set, ← two_power_aleph0]
  exact power_le_power_left two_ne_zero mk_le_aleph0

end TopologyByExample.LindelofDeletedSquare
