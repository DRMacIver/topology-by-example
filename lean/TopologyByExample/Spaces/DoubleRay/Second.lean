/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.DoubleRay
public import Mathlib.Topology.Bases

/-!
# A countable basis for the double ray construction

Use bands over a countable basis on the base, copies of a countable basis
on each wing, and the two caps.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set TopologicalSpace

namespace TopologyByExample.DoubleRay

open Space

variable {X W : Type} [TopologicalSpace X] [TopologicalSpace W] {q : Link W X}

/-- Second countability passes from the base and wings to the whole space. -/
theorem secondCountable [SecondCountableTopology X] [SecondCountableTopology W] :
    SecondCountableTopology (Space q) := by
  let B : Set (Set (Space q)) := band q '' countableBasis X ∪
    (⋃ b, Set.image (wing b) '' countableBasis W) ∪ range cap
  have hc : B.Countable := (((countable_countableBasis _).image _).union
    (countable_iUnion fun _ ↦ (countable_countableBasis _).image _)).union (countable_range _)
  refine IsTopologicalBasis.secondCountableTopology ?_ hc
  apply isTopologicalBasis_of_isOpen_of_nhds
  · rintro _ ((⟨U, hu, rfl⟩ | h) | ⟨b, rfl⟩)
    · exact band_open ((isBasis_countableBasis _).isOpen hu)
    · obtain ⟨b, U, hu, rfl⟩ := mem_iUnion.mp h
      exact wing_open b _ ((isBasis_countableBasis _).isOpen hu)
    · exact cap_open b
  intro z U hz hu
  cases z with
  | base x =>
    obtain ⟨V, hv, hx, hs⟩ := (isBasis_countableBasis X).exists_subset_of_mem_open
      (show x ∈ base ⁻¹' U from hz) hu.1
    refine ⟨band q V, Or.inl (Or.inl (mem_image_of_mem _ hv)), base_mem_band.mpr hx, ?_⟩
    apply Subset.trans _ (band_sub hu)
    exact union_subset_union (image_mono hs) (iUnion_mono fun _ ↦ image_mono (preimage_mono hs))
  | wing b w =>
    obtain ⟨V, hv, hw, hs⟩ := (isBasis_countableBasis W).exists_subset_of_mem_open
      (show w ∈ wing b ⁻¹' U from hz) (hu.2.1 b)
    exact ⟨wing b '' V, Or.inl (Or.inr (mem_iUnion.mpr ⟨b, mem_image_of_mem _ hv⟩)),
      mem_image_of_mem _ hw, image_subset_iff.mpr hs⟩
  | pole b i =>
    exact ⟨cap b, Or.inr (mem_range_self b), pole_mem_cap.mpr rfl, cap_sub hu hz⟩

end TopologyByExample.DoubleRay
