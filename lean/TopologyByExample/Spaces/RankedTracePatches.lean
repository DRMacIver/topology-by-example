/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.RankedTraceSamples

/-!
# Recovering countably many patches from a cover

The old open parts cover the subspace with countably many members. Omitted points lie in
countably many copies of the trace.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.RankedTrace

variable {X : Type} [TopologicalSpace X] {r : X ≃ Branch}

theorem cover_patches {A : Set (Space r)} {ι : Type} {W : ι → Set (Space r)}
    (hw : ∀ i, IsOpen (W i)) (h : A ⊆ ⋃ i, W i) :
    ∃ T : Set ι, T.Countable ∧ ∃ G : Set Motion, G.Countable ∧
      A ⊆ (⋃ i ∈ T, W i) ∪ ⋃ g ∈ G, range (embed r g) := by
  classical
  choose i hi using fun x : A ↦ mem_iUnion.mp (h x.property)
  have patch (x : A) : ∃ U : Set ℝ, IsOpen U ∧ out x.val ∈ U ∧
      ∃ G : Set Motion, G.Finite ∧ out ⁻¹' U ⊆ W (i x) ∪ ⋃ g ∈ G, range (embed r g) := by
    obtain ⟨U, hu, hx, E, he, -, hs⟩ := open_iff.mp (hw (i x)) _ (hi x)
    obtain ⟨G, hg, ht⟩ := he.cover
    refine ⟨U, hu, hx, G, hg, fun y hy ↦ ?_⟩
    by_cases hm : out y ∈ E
    · obtain ⟨g, h, hg⟩ := mem_iUnion₂.mp (ht hm)
      exact .inr (mem_iUnion₂.mpr ⟨g, h, mem_copy.mp hg⟩)
    exact .inl (hs ⟨hy, hm⟩)
  choose U hu hx G hg hs using patch
  obtain ⟨J, hj, hJ⟩ := eq_open_union_countable U hu
  refine ⟨i '' J, hj.image i, ⋃ j ∈ J, G j, hj.biUnion fun j _ ↦ (hg j).countable,
    fun x hax ↦ ?_⟩
  have hm : out x ∈ ⋃ j ∈ J, U j := hJ.symm ▸ mem_iUnion.mpr ⟨⟨x, hax⟩, hx ⟨x, hax⟩⟩
  obtain ⟨j, hj, hu⟩ := mem_iUnion₂.mp hm
  rcases hs j (a := x) hu with hw | hg
  · exact .inl (mem_iUnion₂.mpr ⟨i j, mem_image_of_mem _ hj, hw⟩)
  obtain ⟨g, h, hmem⟩ := mem_iUnion₂.mp hg
  exact .inr (mem_iUnion₂.mpr ⟨g, mem_iUnion₂.mpr ⟨j, hj, h⟩, hmem⟩)

end TopologyByExample.RankedTrace
