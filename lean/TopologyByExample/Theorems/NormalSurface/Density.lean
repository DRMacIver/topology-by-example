/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.NormalSurface.Saturation
public import TopologyByExample.Theorems.CompactHausdorffProperties

/-!
# Hereditary separability and the unbounded chart cover

The closure requests give countably many witnesses beyond some stage.
Add a countable set dense in the part already seen at that stage.
Metrizability would now imply the Lindelöf property.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.NormalSurface

open Set
open SpecialAronszajn Filter Topology

namespace Plan

variable (e : Plan)

-- Point has a different topology for each enumeration, with no preferred global instance.
set_option linter.concreteInstances false

variable [t : TopologicalSpace Point] (h : t = e.space)

include h

open TopologicalSpace

theorem countable_dense (A : Set Point) :
    ∃ E ⊆ A, E.Countable ∧ A ⊆ closure E := by
  obtain ⟨D, hd, hc, i, hi⟩ := e.saturation h A
  let f := (e.row i).read
  obtain ⟨S, hs, ha, ht⟩ := exists_countable_dense_subset (f ⁻¹' A)
  refine ⟨D ∪ f '' S, union_subset hd (image_subset_iff.mpr ha), hc.union (hs.image f), ?_⟩
  intro p hp
  rw [closure_union]
  by_cases hm : p ∈ (e.row i).domain
  · rw [← (e.row i).range_read] at hm
    obtain ⟨x, rfl⟩ := hm
    exact Or.inr ((mapsTo_image f S).closure (e.continuous_read h i) (ht hp))
  exact Or.inl (hi p hm (subset_closure (mem_image_of_mem _ hp)))

theorem hereditary : HereditarilySeparableSpace Point := by
  constructor
  intro A
  obtain ⟨E, ha, hc, hd⟩ := e.countable_dense h A
  have := hc.to_subtype
  refine ⟨range (E.inclusion ha), countable_range _, Subtype.dense_iff.mpr ?_⟩
  rwa [← range_comp, val_comp_inclusion, Subtype.range_coe]

theorem bounded_domain {K : Set Point} (hk : IsLindelof K) :
    ∃ i, K ⊆ (e.row i).domain := by
  have hu : K ⊆ ⋃ i, (e.row i).domain := fun p _ ↦ mem_iUnion.mpr ⟨_, e.covers p⟩
  obtain ⟨S, hc, hs⟩ := hk.elim_countable_subcover _ (e.isOpen_domain h) hu
  obtain ⟨b, hb⟩ := CountableStages.bounded hc
  exact ⟨b, hs.trans (iUnion₂_subset fun i hi ↦ (e.extendsOfLE (show i < b from hb hi).le).sub)⟩

theorem not_lindelof : ¬LindelofSpace Point := by
  intro hl
  obtain ⟨b, hb⟩ := e.bounded_domain h isLindelof_univ
  obtain ⟨i, hi⟩ := exists_gt b
  have hp := hb (mem_univ ⟨e.rank.symm i, 0⟩)
  rw [(e.entry b).domain] at hp
  simp [seen, hi.not_ge] at hp

theorem not_metric : ¬MetrizableSpace Point := by
  intro hm
  obtain ⟨D, -, hc, hd⟩ := e.countable_dense h univ
  have : SeparableSpace Point := ⟨D, hc, fun p ↦ hd (mem_univ p)⟩
  let _ := metrizableSpaceMetric Point
  exact e.not_lindelof h inferInstance

end Plan

end TopologyByExample.NormalSurface
