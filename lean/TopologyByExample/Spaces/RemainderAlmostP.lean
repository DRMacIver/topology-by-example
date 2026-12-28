/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.StoneCechRemainder
public import TopologyByExample.Theorems.VolterraSpaces
public import TopologyByExample.Theorems.GridProperties
import all TopologyByExample.Theorems.CompactHausdorffClasses

/-!
# The remainder of the naturals is a crowded almost P-space

A sequence of basic neighbourhoods of a free ultrafilter has an infinite
pseudointersection, and this supplies a nonempty clopen set in their intersection.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology TopologicalSpace Filter

namespace TopologyByExample.StoneCechRemainder

/-- No singleton is open in the remainder. -/
theorem not_hasIsolatedPoint : ¬ HasIsolatedPoint StoneCechRemainder := by
  rintro ⟨u, hu⟩
  obtain ⟨W, ⟨A, rfl⟩, ha, hs⟩ := isTopologicalBasis_basic.mem_nhds_iff.mp (hu.mem_nhds rfl)
  obtain ⟨v, hv, hne⟩ := exists_ne_mem_basic u ha
  exact hne (hs hv)

/-- Every nonempty Gδ contains a nonempty clopen set. -/
theorem almostP : AlmostPSpace StoneCechRemainder := by
  rintro S hg ⟨u, hu⟩
  obtain ⟨U, ho, rfl⟩ := hg.eq_iInter_nat
  have h (n : ℕ) : ∃ A, u ∈ basicSet A ∧ basicSet A ⊆ U n := by
    obtain ⟨W, ⟨A, rfl⟩, ha, hs⟩ :=
      isTopologicalBasis_basic.mem_nhds_iff.mp ((ho n).mem_nhds (mem_iInter.mp hu n))
    exact ⟨A, ha, hs⟩
  choose A ha hs using h
  have hfin (F : Finset (Set ℕ)) (hf : (F : Set (Set ℕ)) ⊆ range A) :
      (⋂ s ∈ F, s).Infinite := by
    refine fun hh ↦ notMem_of_finite u hh ?_
    refine (biInter_finset_mem (s := fun s : Set ℕ ↦ s) F).mpr fun s hsf ↦ ?_
    obtain ⟨n, rfl⟩ := hf hsf
    exact ha n
  obtain ⟨T, ht, hm⟩ := CompactHausdorff.exists_pseudo_intersection_nat (countable_range A)
    (range_nonempty _) hfin
  exact (basic_nonempty_of_infinite ht).mono (interior_maximal
    (subset_iInter fun n ↦ ((basic_subset_iff _ _).mpr (hm _ (mem_range_self n))).trans (hs n))
    (isClopen_basicSet T).isOpen)

end TopologyByExample.StoneCechRemainder
