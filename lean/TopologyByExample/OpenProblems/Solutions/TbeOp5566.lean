/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.NamedABC

/-!
# TBE-OP-5566: the compact complement topology is locally compact

We prove `FrontierMined.PartialMatchCompactComplementHasLocallyCompact`.
The compact complement topology on the reals is coarser than the Euclidean topology, and every
set that is closed in the Euclidean topology is compact in it: the member of a cover containing a
point of the set misses only a Euclidean compact part of the set. Given an open set `U` containing
`x`, its complement `C` is Euclidean compact and misses `x`, so there is a Euclidean open set `O`
containing `C` whose closure is compact and misses `x`. The complement of `O` is then a compact
neighbourhood of `x` inside `U`: it contains the open set complementary to the closure of `O`.
A short argument; not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5566

open Set Filter Topology
open TopologyByExample TopologyByExample.OpenProblems CompactComplement

/-- A set of the compact complement topology whose underlying set of reals is closed in the
Euclidean topology is compact. -/
theorem isCompact_of_isClosed {K : Set CompactComplement} (hK : IsClosed (ofReal ⁻¹' K)) :
    IsCompact K := by
  classical
  rcases K.eq_empty_or_nonempty with rfl | ⟨x₀, hx₀⟩
  · exact isCompact_empty
  refine isCompact_of_finite_subcover fun U hU hcover ↦ ?_
  obtain ⟨i, hi⟩ := mem_iUnion.1 (hcover hx₀)
  have hC : IsCompact (ofReal ⁻¹' (U i)ᶜ) := isCompact_compl_of_isOpen (hU i) ⟨_, hi⟩
  have hK' : IsCompact (K ∩ (U i)ᶜ) := by
    have := (hC.inter_left hK).image continuous_ofReal
    rwa [← preimage_inter, image_preimage_eq _ ofReal_surjective] at this
  obtain ⟨t, ht⟩ := hK'.elim_finite_subcover U hU fun x hx ↦ hcover hx.1
  refine ⟨insert i t, fun x hx ↦ ?_⟩
  by_cases hxi : x ∈ U i
  · exact mem_iUnion₂.2 ⟨i, Finset.mem_insert_self i t, hxi⟩
  · obtain ⟨j, hj, hxj⟩ := mem_iUnion₂.1 (ht ⟨hx, hxi⟩)
    exact mem_iUnion₂.2 ⟨j, Finset.mem_insert_of_mem hj, hxj⟩

/-- The compact complement topology is locally compact. -/
theorem locallyCompactSpace : LocallyCompactSpace CompactComplement := by
  refine ⟨fun x n hn ↦ ?_⟩
  obtain ⟨U, hUn, hU, hxU⟩ := mem_nhds_iff.1 hn
  have hC : IsCompact (ofReal ⁻¹' Uᶜ) := isCompact_compl_of_isOpen hU ⟨x, hxU⟩
  have hCx : ofReal ⁻¹' Uᶜ ⊆ {toReal x}ᶜ := by
    rintro r hr rfl
    exact hr hxU
  obtain ⟨O, hO, hCO, hclO, hclOc⟩ :=
    exists_open_between_and_isCompact_closure hC isOpen_compl_singleton hCx
  let s : Set CompactComplement := {y | toReal y ∉ O}
  let t : Set CompactComplement := {y | toReal y ∉ closure O}
  have ht : IsOpen t := by
    refine isOpen_iff.2 (Or.inr ?_)
    convert hclOc using 1
    ext r
    simp [t]
  have hxt : x ∈ t := fun h ↦ hclO h rfl
  refine ⟨s, mem_of_superset (ht.mem_nhds hxt) fun y hy h ↦ hy (subset_closure h), ?_, ?_⟩
  · intro y hy
    refine hUn ?_
    by_contra hyU
    exact hy (hCO (show ofReal (toReal y) ∈ Uᶜ by simpa using hyU))
  · refine isCompact_of_isClosed ?_
    convert hO.isClosed_compl using 1
    ext r
    simp [s]

/-- TBE-OP-5566: the compact complement topology is locally compact. -/
theorem proved : FrontierMined.PartialMatchCompactComplementHasLocallyCompact :=
  locallyCompactSpace

end TopologyByExample.OpenProblems.Solutions.TbeOp5566
