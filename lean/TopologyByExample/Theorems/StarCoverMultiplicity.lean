/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.StarCovering
public import TopologyByExample.Theorems.Refinements
import Mathlib.Tactic.TypeStar

/-!
# Stars of covers with small local multiplicity

Around each point take a neighbourhood lying in one member of a
given cover and meeting only a small family of its members. A family
selection among these neighbourhoods produces a subcover.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.StarCover

variable {X Y ι : Type*} [TopologicalSpace X] [TopologicalSpace Y]

variable {𝒱 : Set (Set X)} {b : ClosureCoverSize}

/-- When each point has a neighbourhood meeting few cover members, a small
family selection among suitably chosen neighbourhoods yields a small subcover. -/
theorem FamilyStar.locally_small (h : FamilyStar b X) (ho : ∀ V ∈ 𝒱, IsOpen V)
    (hc : ⋃₀ 𝒱 = univ) (hl : ∀ x, ∃ t ∈ 𝓝 x, b.Small {V ∈ 𝒱 | (V ∩ t).Nonempty}) :
    ∃ S ⊆ 𝒱, b.Small S ∧ ∀ x, ∃ V ∈ S, x ∈ V := by
  choose V hv hx using covered hc
  choose t ht hs using hl
  choose W hw hw' hm using fun x ↦
    mem_nhds_iff.mp (inter_mem ((ho _ (hv x)).mem_nhds (hx x)) (ht x))
  obtain ⟨s, hsmall, he⟩ := h.elim W hw' (fun x ↦ ⟨x, hm x⟩)
  let S := ⋃ y ∈ s, {V ∈ 𝒱 | (V ∩ t y).Nonempty}
  have hsize : b.Small S := by
    cases b
    · exact Finite.biUnion hsmall fun y _ ↦ hs y
    · exact Countable.biUnion hsmall fun y _ ↦ hs y
  refine ⟨S, ?_, hsize, fun x ↦ ?_⟩
  · intro U hU
    obtain ⟨_, _, h⟩ := mem_iUnion₂.mp hU
    exact h.1
  obtain ⟨z, hz, y, hy, p, hpz, hpy⟩ := he x
  exact ⟨V z, mem_iUnion₂.mpr ⟨y, hy, hv z, p, (hw z hpz).1, (hw y hpy).2⟩, (hw z hz).1⟩

/-- Small subcovers of a refinement give small subcovers on the original index set. -/
theorem FamilyStar.of_small_refinement {U : ι → Set X} (h : FamilyStar b X)
    (hr : OpenRefinement (range U) 𝒱)
    (hl : ∀ x, ∃ t ∈ 𝓝 x, b.Small {V ∈ 𝒱 | (V ∩ t).Nonempty}) :
    ∃ s : Set ι, b.Small s ∧ univ ⊆ ⋃ i ∈ s, U i := by
  obtain ⟨S, hs, hb, hc⟩ := h.locally_small hr.isOpen hr.cover hl
  have hf (V : S) : ∃ i, V.val ⊆ U i := by
    obtain ⟨_, ⟨i, rfl⟩, h⟩ := hr.refines _ (hs V.property)
    exact ⟨i, h⟩
  choose f hf using hf
  have hm : b.Small (range f) := by
    cases b
    · have : Finite S := (show S.Finite from hb).to_subtype
      exact finite_range f
    · have : Countable S := (show S.Countable from hb).to_subtype
      exact countable_range f
  refine ⟨range f, hm, fun x _ ↦ ?_⟩
  obtain ⟨V, hv, hx⟩ := hc x
  exact mem_iUnion₂.mpr ⟨_, mem_range_self (⟨V, hv⟩ : S), hf _ hx⟩

/-- Every countably paracompact star-compact space is countably compact. -/
theorem StarCompact.countablyCompact_of_countablyParacompact
    [CountablyParacompactSpace X] (h : StarCompact X) : CountablyCompactSpace X := by
  refine isCountablyCompact_univ_iff.mp
    (isCountablyCompact_iff_countable_open_cover'.mpr fun V ho hc ↦ ?_)
  obtain ⟨𝒱, hv, he, hp, hr⟩ := CountablyParacompactSpace.locallyFinite_refinement
    (range V) (countable_range V) (forall_mem_range.mpr ho)
    (by rw [sUnion_range]; exact univ_subset_iff.mp hc)
  exact FamilyStar.of_small_refinement h ⟨hv, he, hr⟩ (locallyFinite_subtype_iff.mp hp)

/-- Every paracompact star-compact space is compact. -/
theorem StarCompact.compact_of_paracompact [hp : ParacompactSpace X] (h : StarCompact X) :
    CompactSpace X := by
  refine ⟨isCompact_of_finite_subcover fun V ho hc ↦ ?_⟩
  obtain ⟨𝒱, hv, he, hl, hr⟩ := paracompactSpace_iff_sets.mp hp (range V)
    (forall_mem_range.mpr ho) (by rw [sUnion_range]; exact univ_subset_iff.mp hc)
  obtain ⟨s, hs, he⟩ := FamilyStar.of_small_refinement h ⟨hv, he, hr⟩
    (locallyFinite_subtype_iff.mp hl)
  exact ⟨(show s.Finite from hs).toFinset, by simpa only [Finite.mem_toFinset] using he⟩

/-- Every para-Lindelöf star-Lindelöf space is Lindelöf. -/
theorem StarLindelof.lindelof_of_paraLindelof [hp : ParaLindelofSpace X] (h : StarLindelof X) :
    LindelofSpace X := by
  refine ⟨isLindelof_of_countable_subcover fun V ho hc ↦ ?_⟩
  obtain ⟨𝒱, hv, hl⟩ := hp.refineCover (range V) (forall_mem_range.mpr ho)
    (by rw [sUnion_range]; exact univ_subset_iff.mp hc)
  exact FamilyStar.of_small_refinement h (hv 0) hl

end TopologyByExample.StarCover
