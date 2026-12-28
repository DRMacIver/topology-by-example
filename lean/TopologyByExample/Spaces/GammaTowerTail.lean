/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.GammaTowerInterpolate

/-!
# A tower inside a prescribed reserve of integers

An injection into an infinite reserve gives a copy of a least-length
tower there. When a chain misses this reserve, each copied member is
almost contained in every stage of the prescribed prefix.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.GammaTowers.Chain

open Set Cardinal Ordinal Order FranklinRajagopalan

/-- An injection of the ground set preserves towers. -/
theorem image_tower {ι : Type} [Preorder ι] [Nonempty ι] {T : ι → Set ℕ}
    (h : IsTower T) {e : ℕ → ℕ} (he : Function.Injective e) :
    IsTower (fun j ↦ e '' T j) where
  infinite i := (h.infinite i).image he.injOn
  almostSubset_of_le i j hij := by
    rw [almostSubset_iff, ← image_sdiff he]
    exact (h.almostSubset_of_le hij).image _
  infinite_sdiff_of_lt i j hij := by
    rw [← image_sdiff he]
    exact (h.infinite_sdiff_of_lt hij).image he.injOn
  exists_not_almostSubset S hs := by
    by_contra! hbad
    obtain ⟨j⟩ := ‹Nonempty ι›
    have hin : (e ⁻¹' S).Infinite := by
      intro hfin
      refine hs (((hbad j).union (hfin.image e)).subset ?_)
      intro n hn
      by_cases hm : n ∈ e '' T j
      · obtain ⟨x, -, rfl⟩ := hm
        exact Or.inr (mem_image_of_mem e hn)
      exact Or.inl ⟨hn, hm⟩
    obtain ⟨k, hk⟩ := h.exists_not_almostSubset _ hin
    refine hk (((hbad k).preimage he.injOn).subset ?_)
    intro n hn
    refine ⟨hn.1, ?_⟩
    rintro ⟨m, hm, heq⟩
    exact hn.2 (he heq ▸ hm)

variable (C : Chain)

theorem reserve (h : ¬C.Hits) :
    ∃ S : Set ℕ, S.Infinite ∧ ∀ i, S ⊆* C.prefixAt i := by
  unfold Hits at h
  push Not at h
  obtain ⟨S, hs, hf⟩ := h
  refine ⟨S, hs, fun i ↦ AlmostSubset.trans ?_ (C.prefixAt_mono (le_succ i))⟩
  rw [prefixAt_succ, almostSubset_iff, sdiff_eq, compl_compl]
  exact hf i

theorem has_tail (h : ¬C.Hits) :
    ∃ V : Index → Set ℕ, IsTower V ∧ ∀ j i, V j ⊆* C.prefixAt i := by
  obtain ⟨S, hs, hu⟩ := C.reserve h
  let e : ℕ → ℕ := fun n ↦ (hs.natEmbedding _ n).val
  have he : Function.Injective e := fun _ _ hh ↦
    (hs.natEmbedding _).injective (Subtype.ext hh)
  refine ⟨_, image_tower isTower_tower he, fun j i ↦ AlmostSubset.subset_trans ?_ (hu i)⟩
  rintro _ ⟨n, -, rfl⟩
  exact (hs.natEmbedding _ n).property

end TopologyByExample.GammaTowers.Chain
