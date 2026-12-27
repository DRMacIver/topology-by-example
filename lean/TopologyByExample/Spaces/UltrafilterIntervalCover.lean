/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.UltrafilterIntervalRegions
public import TopologyByExample.Theorems.CompactTests
import Mathlib.Topology.Order.LeftRightNhds
import Mathlib.Topology.Compactness.Lindelof

/-!
# Countable covers by intervals with ultrafilter endpoints

A countable cover of the ordinary trace by intervals takes care of all
points over that trace. The remaining fibres are indexed by one-sided
isolated points of the complement, of which there are only countably many.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.UltrafilterIntervals

open Space CompactTests

private theorem countable_ends (U : Set ℝ) (s : Bool) (p : StoneCechRemainder) :
    {x | x ∉ U ∧ tip x s p ∈ fill U}.Countable := by
  cases s
  · apply (countable_setOfPred_isolated_left_within (s := Uᶜ)).mono
    rintro x ⟨hx, ht⟩
    obtain ⟨a, ha, hs⟩ := ht
    refine ⟨hx, empty_mem_iff_bot.mp ?_⟩
    filter_upwards [self_mem_nhdsWithin, mem_nhdsWithin_of_mem_nhds (lt_mem_nhds ha)]
      with y hy hy'
    exact (hy.1 (hs ⟨hy', hy.2⟩)).elim
  apply (countable_setOfPred_isolated_right_within (s := Uᶜ)).mono
  rintro x ⟨hx, ht⟩
  obtain ⟨b, hb, hs⟩ := ht
  refine ⟨hx, empty_mem_iff_bot.mp ?_⟩
  filter_upwards [self_mem_nhdsWithin, mem_nhdsWithin_of_mem_nhds (gt_mem_nhds hb)]
    with y hy hy'
  exact (hy.1 (hs ⟨hy.2, hy'⟩)).elim

namespace Domain

variable (D : Domain)

/-- A countable cover by compact open intervals, including the inward fibres. -/
theorem countable_cover : ∃ I : Set (ℝ × ℝ), I.Countable ∧ (∀ i ∈ I, i.1 < i.2) ∧
    fill D.carrier = ⋃ i ∈ I, segment i.1 i.2 := by
  classical
  let J := {i : ℝ × ℝ | i.1 < i.2 ∧ Ioo i.1 i.2 ⊆ D.carrier}
  have hc : D.carrier ⊆ ⋃ i ∈ J, Ioo i.1 i.2 := by
    intro x hx
    obtain ⟨a, b, h, hs⟩ := mem_nhds_iff_exists_Ioo_subset.mp (D.isOpen.mem_nhds hx)
    exact mem_iUnion₂.mpr ⟨(a, b), ⟨h.1.trans h.2, hs⟩, h⟩
  have hL : IsLindelof D.carrier := IsLindelof.of_coe
  obtain ⟨I, hi, hf, hs⟩ := hL.elim_countable_subcover_image (b := J)
    (c := fun i : ℝ × ℝ ↦ Ioo i.1 i.2) (fun _ _ ↦ isOpen_Ioo) hc
  obtain ⟨p⟩ := (inferInstance : Nonempty StoneCechRemainder)
  let E (s : Bool) := {x | x ∉ D.carrier ∧ tip x s p ∈ fill D.carrier}
  have he (s : Bool) (x : ℝ) (hx : x ∈ E s) :
      ∃ i ∈ J, tip x s p ∈ segment i.1 i.2 := by
    obtain ⟨a, b, hab, h, hm⟩ := exists_segment D.isOpen hx.2
    exact ⟨(a, b), ⟨hab, h⟩, hm⟩
  choose! k hk hm using he
  let T := I ∪ ⋃ s : Bool, k s '' E s
  have ht : T ⊆ J := by
    apply union_subset hi
    refine iUnion_subset fun s ↦ ?_
    rintro _ ⟨x, hx, rfl⟩
    exact hk s x hx
  have hc' : T.Countable := hf.union (countable_iUnion fun s ↦
    (countable_ends _ s p).image (k s))
  refine ⟨T, hc', fun i h ↦ (ht h).1, le_antisymm ?_
    (iUnion₂_subset fun i h ↦ segment_subset_fill (ht h).1 (ht h).2)⟩
  intro y hy
  by_cases h : coord y ∈ D.carrier
  · obtain ⟨i, hi, hz⟩ := mem_iUnion₂.mp (hs h)
    exact mem_iUnion₂.mpr ⟨i, Or.inl hi, Or.inl hz⟩
  cases y with
  | line x => exact (h hy).elim
  | tip x s q =>
    have hx : x ∈ E s := ⟨h, by cases s <;> exact hy⟩
    exact mem_iUnion₂.mpr ⟨k s x, Or.inr (mem_iUnion.mpr ⟨s, x, hx, rfl⟩),
      tip_mem_segment.mpr (tip_mem_segment.mp (hm s x hx))⟩

/-- Every region is a countable union of compact subspaces. -/
theorem sigmaCompactSpace : SigmaCompactSpace D.Region := by
  obtain ⟨I, hc, hi, he⟩ := D.countable_cover
  rw [← isSigmaCompact_iff_sigmaCompactSpace, he]
  exact isSigmaCompact_biUnion hc fun i h ↦ (compact_segment (hi i h)).isSigmaCompact

/-- Finite unions of the initial segments of a countable cover suffice to
contain every compact subset. -/
theorem hemicompact : Hemicompact D.Region := by
  have := D.prespectralSpace
  have := D.sigmaCompactSpace
  exact weak_sigma_hemi

end Domain

end TopologyByExample.UltrafilterIntervals
