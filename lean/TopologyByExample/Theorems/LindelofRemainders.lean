/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.LocalCountability
public import TopologyByExample.Theorems.SmallClasses
import Mathlib.Tactic.TypeStar

/-!
# Lindelöf subspaces with a discrete remainder

A Lindelöf kernel and a discrete remainder reduce Lindelöfness to a
bound on the complements of neighbourhoods of the kernel. For almost
discrete spaces this gives a local criterion at one point.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X] {S K : Set X}

/-- A discrete Lindelöf subspace is countable. -/
theorem countable_of_discrete_lindelof (hs : IsLindelof S) (hd : IsDiscrete S) :
    S.Countable := by
  have : DiscreteTopology S := isDiscrete_iff_discreteTopology.mp hd
  exact countable_coe_iff.mp (countable_univ_iff.mp
    (isLindelof_iff_countable.mp (isLindelof_iff_isLindelof_univ.mp hs)))

/-- Removing an open set containing the Lindelöf kernel must leave
only countably many points. -/
theorem isLindelof_iff_of_discrete_remainder (hk : K ⊆ S) (hl : IsLindelof K)
    (hd : IsDiscrete (S \ K)) :
    IsLindelof S ↔ ∀ U, IsOpen U → K ⊆ U → (S \ U).Countable := by
  constructor
  · intro hs U ho hu
    exact countable_of_discrete_lindelof (hs.diff ho)
      (hd.mono (sdiff_subset_sdiff_right hu))
  intro h
  refine isLindelof_iff_countable_subcover.mpr fun V ho hc ↦ ?_
  obtain ⟨I, hi, ht⟩ := hl.elim_countable_subcover V ho (hk.trans hc)
  have hs := h _ (isOpen_biUnion fun i _ ↦ ho i) ht
  obtain ⟨J, hj, hj'⟩ := hs.isLindelof.elim_countable_subcover V ho
    (sdiff_subset.trans hc)
  refine ⟨I ∪ J, hi.union hj, fun x hx ↦ ?_⟩
  by_cases hm : x ∈ ⋃ i ∈ I, V i
  · obtain ⟨i, hi', hv⟩ := mem_iUnion₂.mp hm
    exact mem_iUnion₂.mpr ⟨i, Or.inl hi', hv⟩
  obtain ⟨j, hj'', hv⟩ := mem_iUnion₂.mp (hj' ⟨hx, hm⟩)
  exact mem_iUnion₂.mpr ⟨j, Or.inr hj'', hv⟩

/-- When all points except possibly p are isolated, local Lindelöfness
is equivalent to the existence of a neighbourhood of p contained in
every open neighbourhood up to a countable set. -/
theorem locallyLindelof_iff_of_isolated_compl {p : X}
    (hp : ∀ x, x ≠ p → IsOpen ({x} : Set X)) :
    LocallyLindelofSpace X ↔ ∃ S ∈ 𝓝 p, ∀ U, IsOpen U → p ∈ U → (S \ U).Countable := by
  have criterion (T : Set X) (ht : T ∈ 𝓝 p) :
      IsLindelof T ↔ ∀ U, IsOpen U → p ∈ U → (T \ U).Countable := by
    have hd : IsDiscrete (T \ {p}) := isDiscrete_iff_forall_mem_exists_isOpen.mpr
      fun x hx ↦ ⟨{x}, hp x hx.2, inter_eq_self_of_subset_left (singleton_subset_iff.mpr hx)⟩
    rw [isLindelof_iff_of_discrete_remainder
      (singleton_subset_iff.mpr (mem_of_mem_nhds ht)) (countable_singleton p).isLindelof hd]
    simp only [singleton_subset_iff]
  constructor
  · intro h
    obtain ⟨T, ht, hl⟩ := h.out p
    exact ⟨T, ht, (criterion T ht).mp hl⟩
  rintro ⟨T, ht, hl⟩
  constructor
  intro x
  by_cases hx : x = p
  · subst x
    exact ⟨T, ht, (criterion T ht).mpr hl⟩
  exact ⟨{x}, (hp x hx).mem_nhds rfl, (countable_singleton x).isLindelof⟩

end TopologyByExample
