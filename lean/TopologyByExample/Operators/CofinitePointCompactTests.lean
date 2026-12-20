/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Operators.CofinitePoint
public import TopologyByExample.Operators.SmythPowerdomain.Basic

/-!
# Coherence after adjoining a cofinite point

In a T₁ space the extension is coherent exactly when each compact subspace
is hereditarily compact. Intersect the copy of a compact set with the
union of the new point and an arbitrary part of that copy. Conversely
only intersections missing the new point require any argument.

The proofs adapt the intersection arguments from the UltrafilterCofinite
space and the KC obstruction for the cofinite point.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set TopologicalSpace

namespace TopologyByExample.CofinitePoint

variable {X : Type*} [TopologicalSpace X]

private theorem compact_part (h : ∀ K : Set X, IsCompact K → ∀ S ⊆ K, IsCompact S)
    {K L : Set (CofinitePoint X)} (hk : IsCompact K) (hp : point ∉ K) (hl : L ⊆ K) :
    IsCompact L := by
  have he (A : Set (CofinitePoint X)) (ha : A ⊆ K) : base '' (base ⁻¹' A) = A := by
    rw [image_preimage_eq_inter_range, inter_eq_left]
    rintro (_ | x) hx
    · exact (hp (ha hx)).elim
    · exact ⟨x, rfl⟩
  have hc : IsCompact (base ⁻¹' K) := openEmbedding.isEmbedding.isCompact_iff.mpr
    (by rwa [he K Subset.rfl])
  rw [← he L hl]
  exact (h _ hc _ (preimage_mono hl)).image openEmbedding.continuous

/-- Hereditary compactness on compact subspaces suffices without separation. -/
theorem coherent_of_compact_subsets (h : ∀ K : Set X, IsCompact K → ∀ S ⊆ K, IsCompact S) :
    CoherentSpace (CofinitePoint X) where
  isCompact_inter K L hk _ hl _ := by
    by_cases hp : point ∈ K
    · by_cases hq : point ∈ L
      · exact compact_of_mem ⟨hp, hq⟩
      exact compact_part h hl hq inter_subset_right
    exact compact_part h hk hp inter_subset_left

/-- For a T₁ base the compact-subset test is also necessary. -/
theorem coherent_iff_compact_subsets [T1Space X] :
    CoherentSpace (CofinitePoint X) ↔ ∀ K : Set X, IsCompact K → ∀ S ⊆ K, IsCompact S := by
  refine ⟨fun h K hk S hs ↦ ?_, coherent_of_compact_subsets⟩
  have : T1Space (CofinitePoint X) := t1Space_iff.mpr inferInstance
  apply openEmbedding.isEmbedding.isCompact_iff.mpr
  have he : base '' S = base '' K ∩ insert point (base '' S) := by
    refine Subset.antisymm (subset_inter (image_mono hs) (subset_insert _ _)) ?_
    rintro _ ⟨⟨x, _, rfl⟩, hx⟩
    exact hx.resolve_left (by simp)
  rw [he]
  exact h.isCompact_inter _ _ (hk.image openEmbedding.continuous)
    (SmythPowerdomain.isSaturated_of_t1Space _) (compact_of_mem (mem_insert _ _))
    (SmythPowerdomain.isSaturated_of_t1Space _)

/-- If all compact sets are finite, adjoining a cofinite point gives a coherent space. -/
theorem coherent_of_anticompact [AnticompactSpace X] : CoherentSpace (CofinitePoint X) :=
  coherent_of_compact_subsets fun K hk _ hs ↦
    ((AnticompactSpace.finite_of_isCompact K hk).subset hs).isCompact

end TopologyByExample.CofinitePoint
