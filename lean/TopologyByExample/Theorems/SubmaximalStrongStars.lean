/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SubmaximalStarCovers
public import TopologyByExample.Theorems.DiscreteCovers
public import TopologyByExample.Theorems.LocalMeagre

/-!
# Strong star covers of submaximal spaces

Finite selections force dense isolated points. Countable selections
make the nonisolated part meagre and yield σ-discreteness.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology

namespace TopologyByExample.SubmaximalSpace

open StarCover

variable {X : Type*} [TopologicalSpace X]

/-- Strong star-compactness forces dense isolated points in a submaximal space. -/
theorem denseIsolated_of_stronglyStarCompact (h : SubmaximalSpace X)
    (hs : StronglyStarCompact X) : DenseIsolatedPoints X := by
  refine DenseIsolatedPoints.iff.mpr fun U hu hn ↦ ?_
  by_contra! hi
  obtain ⟨V, -, ho, hne, A, ha, E, hd, he⟩ :=
    h.open_subset_covered_by_nowhere_dense (b := .finite) hs hu hn hi
  have : Finite A := (show A.Finite from ha).to_subtype
  exact hne.ne_empty (subset_empty_iff.mp
    ((interior_maximal (he.trans subset_closure) ho).trans (IsNowhereDense.iUnion hd).subset))

private theorem meagre_nonisolated (h : SubmaximalSpace X) (hs : StronglyStarLindelof X) :
    IsMeagre {x : X | ¬ IsOpen ({x} : Set X)} := by
  refine isMeagre_of_locally fun U hu hn ↦ ?_
  by_cases hi : ∃ x ∈ U, IsOpen ({x} : Set X)
  · obtain ⟨x, hx, ho⟩ := hi
    refine ⟨_, singleton_subset_iff.mpr hx, ho, singleton_nonempty _, ?_⟩
    simpa [ho] using (IsMeagre.empty (X := X))
  push Not at hi
  obtain ⟨V, hv, ho, hne, A, ha, E, hd, he⟩ :=
    h.open_subset_covered_by_nowhere_dense (b := .countable) hs hu hn hi
  have : Countable A := (show A.Countable from ha).to_subtype
  exact ⟨V, hv, ho, hne, (isMeagre_iUnion fun i ↦ (hd i).isMeagre).mono
    (inter_subset_left.trans he)⟩

/-- Strong star-Lindelöfness forces σ-discreteness in a submaximal space. -/
theorem sigmaDiscrete_of_stronglyStarLindelof (h : SubmaximalSpace X)
    (hs : StronglyStarLindelof X) : SigmaDiscreteSpace X := by
  let I := {x : X | IsOpen ({x} : Set X)}
  obtain ⟨S, hd, hc, he⟩ := isMeagre_iff_countable_union_isNowhereDense.mp
    (h.meagre_nonisolated hs)
  obtain ⟨A, ha⟩ := (hc.insert I).exists_eq_range ⟨_, mem_insert _ _⟩
  refine ⟨A, eq_univ_of_forall fun x ↦ ?_, fun n ↦ ?_⟩
  · rw [← sUnion_range, ← ha, sUnion_insert]
    exact or_iff_not_imp_left.mpr fun hx ↦ he hx
  have hh : A n ∈ insert I S := ha.symm ▸ mem_range_self n
  rcases hh with hh | hh
  · rw [hh]
    exact isDiscrete_iff_forall_mem_exists_isOpen.mpr fun x hx ↦
      ⟨{x}, hx, inter_eq_left.mpr (singleton_subset_iff.mpr hx)⟩
  exact NodecSpace.iff_discrete.mp h.nodec _ (hd _ hh)

end TopologyByExample.SubmaximalSpace
