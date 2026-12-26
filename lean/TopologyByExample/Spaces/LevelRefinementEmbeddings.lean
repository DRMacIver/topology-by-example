/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.LevelRefinement

/-!
# Open embeddings and pullbacks of level functions

A continuous injection pulls back small sets. An open injection carries
small sets to small sets. Therefore an open embedding lifts to an open
embedding between the two refinements.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.LevelRefinement

variable {Y Z : Type} [TopologicalSpace Y] [TopologicalSpace Z]
  {k : Z → ℕ} {f : Y → Z}

/-- The pullback of a small set under a continuous injection is small. -/
theorem Small.preimage {S : Set Z} (hs : Small k S) (hf : Injective f) (hc : Continuous f) :
    Small (k ∘ f) (f ⁻¹' S) := by
  obtain ⟨V, ho, hp⟩ := hs.expand
  exact ⟨fun n ↦ (hs.finite n).preimage hf.injOn, fun x ↦ f ⁻¹' V (f x),
    fun _ hx ↦ ⟨(ho _ hx).1.preimage hc, (ho _ hx).2⟩,
    fun y ↦ (hp (f y)).preimage hf.injOn⟩

/-- The image of a small set under an open injection is small. -/
theorem Small.image {S : Set Y} (hs : Small (k ∘ f) S) (hf : Injective f)
    (hopen : IsOpenMap f) : Small k (f '' S) := by
  classical
  obtain ⟨V, ho, hp⟩ := hs.expand
  let W (z : Z) := ⋃ y, ⋃ (_ : f y = z), f '' V y
  have hw (y : Y) : W (f y) = f '' V y := by
    refine Subset.antisymm (iUnion_subset fun x ↦ iUnion_subset fun he ↦ ?_)
      (subset_iUnion₂_of_subset y rfl Subset.rfl)
    rw [hf he]
  refine ⟨fun n ↦ ((hs.finite n).image f).subset ?_, W, ?_, fun z ↦ ?_⟩
  · rintro _ ⟨⟨y, hy, rfl⟩, he⟩
    exact ⟨y, ⟨hy, he⟩, rfl⟩
  · rintro _ ⟨y, hy, rfl⟩
    rw [hw]
    exact ⟨hopen _ (ho y hy).1, mem_image_of_mem _ (ho y hy).2⟩
  by_cases hz : z ∈ range f
  · obtain ⟨x, rfl⟩ := hz
    refine ((hp x).image f).subset ?_
    rintro _ ⟨⟨y, hy, rfl⟩, hx⟩
    rw [hw] at hx
    exact ⟨y, ⟨hy, hf.mem_set_image.mp hx⟩, rfl⟩
  refine finite_empty.subset ?_
  rintro _ ⟨⟨y, _, rfl⟩, hx⟩
  rw [hw] at hx
  exact (hz (image_subset_range _ _ hx)).elim

/-- Apply the original map to points of the refinement. -/
def map (k : Z → ℕ) (f : Y → Z) (p : Space (k ∘ f)) : Space k := ⟨f p.val⟩

/-- An open embedding remains an open embedding under the two level refinements. -/
theorem openEmbedding (hf : IsOpenEmbedding f) : IsOpenEmbedding (map k f) := by
  apply IsOpenEmbedding.of_continuous_injective_isOpenMap
  · refine continuous_def.mpr fun U hu ↦ isOpen_iff.mpr fun p hp ↦ ?_
    obtain ⟨O, ho, hx, S, hs, hn, ht⟩ := isOpen_iff.mp hu (map k f p) hp
    exact ⟨_, ho.preimage hf.continuous, hx, _, hs.preimage hf.injective hf.continuous,
      hn, fun q hq ↦ ht (show (map k f q).val ∈ O \ S from hq)⟩
  · exact fun _ _ he ↦ Space.ext (hf.injective (congrArg Space.val he))
  intro U hu
  apply isOpen_iff.mpr
  rintro _ ⟨x, hx, rfl⟩
  obtain ⟨O, ho, hp, S, hs, hn, ht⟩ := isOpen_iff.mp hu x hx
  refine ⟨_, hf.isOpenMap _ ho, mem_image_of_mem _ hp, _,
    hs.image hf.injective hf.isOpenMap, fun e ↦ hn (hf.injective.mem_set_image.mp e), ?_⟩
  rintro z ⟨⟨y, hy, he⟩, hz⟩
  exact ⟨⟨y⟩, ht ⟨hy, fun e ↦ hz ⟨y, e, he⟩⟩, Space.ext he⟩

end TopologyByExample.LevelRefinement
