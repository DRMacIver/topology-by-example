/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PointwiseTypeCriteria
import Mathlib.Tactic.TypeStar

/-!
# Closed subspaces with a small remainder

When adding the remainder to every nonempty compact set still gives
a compact set, the same enlargement lifts countable outer bases.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y] {e : X → Y}

namespace CountableTypeSpace

/-- Add the complement of a closed subspace to a compact witness in it. -/
theorem character_add_remainder (he : IsClosedEmbedding e) {L : Set X}
    (hb : (𝓝ˢ L).IsCountablyGenerated) :
    (𝓝ˢ (e '' L ∪ (range e)ᶜ)).IsCountablyGenerated := by
  obtain ⟨U, ho, hu⟩ := (hasBasis_nhdsSet L).exists_antitone_subbasis
  let B (n : ℕ) := e '' U n ∪ (range e)ᶜ
  have hopen (n : ℕ) : IsOpen (B n) := by
    have h : B n = (e '' (U n)ᶜ)ᶜ := by
      ext y
      constructor
      · rintro (⟨x, hx, rfl⟩ | h) ⟨z, hz, hze⟩
        · exact hz ((he.injective hze).symm ▸ hx)
        exact h ⟨z, hze⟩
      intro hy
      by_cases h : y ∈ range e
      · obtain ⟨x, rfl⟩ := h
        exact .inl ⟨x, Classical.byContradiction fun hx ↦ hy ⟨x, hx, rfl⟩, rfl⟩
      exact .inr h
    rw [h]
    exact (he.isClosedMap _ (ho n).1.isClosed_compl).isOpen_compl
  have hbase : (𝓝ˢ (e '' L ∪ (range e)ᶜ)).HasBasis (fun _ ↦ True) B := by
    refine hasBasis_iff.mpr fun W ↦ ⟨fun hw ↦ ?_, ?_⟩
    · obtain ⟨V, hv, hs, ht⟩ := mem_nhdsSet_iff_exists.mp hw
      obtain ⟨n, -, hn⟩ := hu.toHasBasis.mem_iff.mp
        ((hv.preimage he.continuous).mem_nhdsSet.mpr
          (image_subset_iff.mp (subset_union_left.trans hs)))
      exact ⟨n, trivial, (union_subset (image_subset_iff.mpr hn)
        (subset_union_right.trans hs)).trans ht⟩
    rintro ⟨n, -, hn⟩
    exact mem_of_superset ((hopen n).mem_nhdsSet.mpr
      (union_subset_union (image_mono (ho n).2) Subset.rfl)) hn
  exact hbase.isCountablyGenerated

/-- Countable type ascends from a closed subspace when the remainder
can be added to each nonempty compact set without losing compactness. -/
theorem of_remainder (he : IsClosedEmbedding e) (hempty : IsEmpty X → CountableTypeSpace Y)
    (hadd : ∀ L : Set X, L.Nonempty → IsCompact L → IsCompact (e '' L ∪ (range e)ᶜ))
    (h : CountableTypeSpace X) : CountableTypeSpace Y := by
  rcases isEmpty_or_nonempty X with h' | h'
  · exact hempty h'
  obtain ⟨x⟩ := h'
  intro K hk
  obtain ⟨L, hs, hl, hb⟩ := h _ ((he.isProperMap.isCompact_preimage hk).insert x)
  refine ⟨_, ?_, hadd L ⟨x, hs (mem_insert _ _)⟩ hl, character_add_remainder he hb⟩
  intro y hy
  by_cases hm : y ∈ range e
  · obtain ⟨z, rfl⟩ := hm
    exact .inl ⟨z, hs (.inr hy), rfl⟩
  exact .inr hm

/-- A compact remainder suffices, even when the original space is empty. -/
theorem of_compact_remainder (he : IsClosedEmbedding e) (hd : IsCompact (range e)ᶜ) :
    CountableTypeSpace Y ↔ CountableTypeSpace X := by
  refine ⟨fun h ↦ h.preimage he.isProperMap,
    of_remainder he (fun hx ↦ ?_) (fun _ _ hk ↦ (hk.image he.continuous).union hd)⟩
  have hu : (range e)ᶜ = univ := by simp [hx]
  have : CompactSpace Y := ⟨hu ▸ hd⟩
  exact of_compact

end CountableTypeSpace

namespace PointwiseCountableType

/-- Pointwise countable type ascends by adding the remainder to each compact witness. -/
theorem of_remainder (he : IsClosedEmbedding e) (hempty : IsEmpty X → CountableTypeSpace Y)
    (hadd : ∀ L : Set X, L.Nonempty → IsCompact L → IsCompact (e '' L ∪ (range e)ᶜ))
    (h : PointwiseCountableType X) : PointwiseCountableType Y := by
  rcases isEmpty_or_nonempty X with h' | h'
  · exact (hempty h').pointwise
  obtain ⟨x⟩ := h'
  intro y
  by_cases hm : y ∈ range e
  · obtain ⟨z, rfl⟩ := hm
    obtain ⟨L, hz, hl, hb⟩ := h z
    exact ⟨e '' L ∪ (range e)ᶜ, .inl (mem_image_of_mem _ hz), hadd L ⟨z, hz⟩ hl,
      CountableTypeSpace.character_add_remainder he hb⟩
  obtain ⟨L, hx, hl, hb⟩ := h x
  exact ⟨e '' L ∪ (range e)ᶜ, .inr hm, hadd L ⟨x, hx⟩ hl,
    CountableTypeSpace.character_add_remainder he hb⟩

/-- A compact remainder preserves and reflects pointwise countable type. -/
theorem of_compact_remainder (he : IsClosedEmbedding e) (hd : IsCompact (range e)ᶜ) :
    PointwiseCountableType Y ↔ PointwiseCountableType X := by
  refine ⟨fun h ↦ h.preimage he.isProperMap,
    of_remainder he (fun hx ↦ ?_) (fun _ _ hk ↦ (hk.image he.continuous).union hd)⟩
  exact (CountableTypeSpace.of_compact_remainder he hd).mpr CountableTypeSpace.of_compact

end PointwiseCountableType
end TopologyByExample
