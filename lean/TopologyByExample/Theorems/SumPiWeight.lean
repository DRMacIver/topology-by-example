/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PiBases
public import Mathlib.Topology.Constructions.SumProd
import Mathlib.Tactic.TypeStar

/-!
# Countable π-weight in disjoint sums

A π-base restricts to each open summand by keeping the members contained in
that summand. Conversely, the union of the two families gives a π-base of the sum.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology

namespace TopologyByExample.CountablePiWeight

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- Open subspaces inherit countable π-weight. -/
theorem of_isOpenEmbedding {f : X → Y} (hf : IsOpenEmbedding f) (h : CountablePiWeight Y) :
    CountablePiWeight X := by
  obtain ⟨B, ⟨ho, hr⟩, hc⟩ := h.out
  refine ⟨preimage f '' {b ∈ B | b ⊆ range f}, ⟨?_, ?_⟩, (hc.mono (sep_subset _ _)).image _⟩
  · rintro _ ⟨b, ⟨hb, hs⟩, rfl⟩
    exact ⟨(ho b hb).1.preimage hf.continuous, (ho b hb).2.preimage' hs⟩
  intro U hU hn
  obtain ⟨b, hb, hs⟩ := hr _ (hf.isOpenMap U hU) (hn.image f)
  exact ⟨_, ⟨b, ⟨hb, hs.trans (image_subset_range f U)⟩, rfl⟩,
    preimage_subset hs hf.injective.injOn⟩

/-- A disjoint sum has countable π-weight if and only if both summands do. -/
theorem sum_iff : CountablePiWeight (X ⊕ Y) ↔ CountablePiWeight X ∧ CountablePiWeight Y := by
  refine ⟨fun h ↦ ⟨of_isOpenEmbedding .inl h, of_isOpenEmbedding .inr h⟩, ?_⟩
  rintro ⟨hx, hy⟩
  obtain ⟨B, ⟨ho, hr⟩, hc⟩ := hx.out
  obtain ⟨C, ⟨ho', hr'⟩, hc'⟩ := hy.out
  refine ⟨_, ⟨?_, ?_⟩, (hc.image (image (@Sum.inl X Y))).union (hc'.image (image Sum.inr))⟩
  · rintro _ (⟨b, hb, rfl⟩ | ⟨c, hc, rfl⟩)
    · exact ⟨isOpenMap_inl _ (ho b hb).1, (ho b hb).2.image _⟩
    · exact ⟨isOpenMap_inr _ (ho' c hc).1, (ho' c hc).2.image _⟩
  rintro U hU ⟨x | y, h⟩
  · obtain ⟨b, hb, hs⟩ := hr _ (hU.preimage continuous_inl) ⟨x, h⟩
    exact ⟨_, Or.inl (mem_image_of_mem _ hb), image_subset_iff.mpr hs⟩
  · obtain ⟨c, hc, hs⟩ := hr' _ (hU.preimage continuous_inr) ⟨y, h⟩
    exact ⟨_, Or.inr (mem_image_of_mem _ hc), image_subset_iff.mpr hs⟩

end TopologyByExample.CountablePiWeight
