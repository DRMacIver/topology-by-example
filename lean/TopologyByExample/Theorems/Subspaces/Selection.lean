/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CoverGames
import all TopologyByExample.Theorems.CoverGames

/-!
# Restricting open-cover games to closed subspaces

Extend each open set to include the whole exterior of the subspace. Every
move lifts separately, so even strategies with restricted memory transfer.
For compact targets this uses compactness of preimages under closed embeddings.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

open Set Topology

namespace TopologyByExample.CoverGames

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y] {f : Y → X}
  {k : Kind} {r : Size} {m : Memory}

private def extend (f : Y → X) (u : Set Y) : Set X := (f '' uᶜ)ᶜ

private theorem trace_extend (hf : IsClosedEmbedding f) (u : Set Y) :
    f ⁻¹' extend f u = u := by
  rw [extend, preimage_compl, hf.injective.preimage_image, compl_compl]

private theorem legal_extend (hf : IsClosedEmbedding f) {U : Set (Set Y)} (h : Legal k U) :
    Legal k (extend f '' U) := by
  refine ⟨h.1.image _, ?_, ?_, ?_⟩
  · rintro _ ⟨u, hu, rfl⟩
    exact (hf.isClosedMap _ (h.2.1 u hu).isClosed_compl).isOpen_compl
  · rintro hk ⟨u, hu, he⟩
    have ht := trace_extend hf u
    rw [he, preimage_univ] at ht
    exact h.2.2.1 hk (ht.symm ▸ hu)
  intro s hs
  have lift : ∃ u ∈ U, f ⁻¹' s ⊆ u := by
    by_cases he : f ⁻¹' s = ∅
    · obtain ⟨u, hu⟩ := h.1
      exact ⟨u, hu, he.symm ▸ empty_subset _⟩
    apply h.2.2.2
    cases k with
    | omega => exact Set.Finite.preimage hf.injective.injOn hs
    | compact => exact hf.isCompact_preimage hs
    | point =>
      obtain ⟨x, rfl⟩ := hs
      obtain ⟨y, hy⟩ := ne_empty_iff_nonempty.mp he
      refine ⟨y, ?_⟩
      rw [← show f y = x from hy]
      ext z
      exact hf.injective.eq_iff
  obtain ⟨u, hu, hsu⟩ := lift
  refine ⟨_, mem_image_of_mem (extend f) hu, ?_⟩
  rintro _ hx ⟨y, hy, rfl⟩
  exact hy (hsu hx)

private theorem trace_subset (hf : IsClosedEmbedding f) {U : Set (Set Y)} {V : Set (Set X)}
    (h : V ⊆ extend f '' U) : Set.preimage f '' V ⊆ U := by
  rintro _ ⟨v, hv, rfl⟩
  obtain ⟨u, hu, rfl⟩ := h hv
  rwa [trace_extend hf]

private theorem trace_covers (hf : IsClosedEmbedding f) {V : Set (Set X)} (h : Covers k V) :
    Covers k (Set.preimage f '' V) := by
  intro s hs
  have ht : k.target (f '' s) := by
    cases k with
    | point =>
      obtain ⟨y, rfl⟩ := hs
      exact ⟨f y, image_singleton⟩
    | omega => exact Set.Finite.image _ hs
    | compact => exact IsCompact.image hs hf.continuous
  obtain ⟨v, hv, hsv⟩ := h _ ht
  exact ⟨_, mem_image_of_mem (Set.preimage f) hv, image_subset_iff.mp hsv⟩

/-- Countable subcovers for any of the three target families pass to closed subspaces. -/
public theorem CountableSubcover.of_closedEmbedding (hf : IsClosedEmbedding f)
    (h : CountableSubcover k X) : CountableSubcover k Y := by
  constructor
  intro U hu
  obtain ⟨V, hv, hc, he⟩ := h.out _ (legal_extend hf hu)
  exact ⟨_, trace_subset hf hv, hc.image _, trace_covers hf he⟩

/-- The size of the selections and the information available to the player are unchanged. -/
public theorem Wins.of_closedEmbedding (hf : IsClosedEmbedding f)
    (h : Wins k r m X) : Wins k r m Y := by
  obtain ⟨F, hagree, hwin⟩ := h.out
  let play (U : ℕ → Set (Set Y)) (n : ℕ) := extend f '' U n
  refine ⟨fun U n ↦ Set.preimage f '' F (play U) n, ?_, ?_⟩
  · intro U V n huv
    exact congrArg (Set.image (Set.preimage f)) (hagree _ _ n fun i hi ↦
      congrArg (Set.image (extend f)) (huv i hi))
  intro U hu
  obtain ⟨hsize, hcov⟩ := hwin (play U) fun n ↦ legal_extend hf (hu n)
  refine ⟨fun n ↦ ⟨trace_subset hf (hsize n).1, push_size _ (hsize n).2⟩, ?_⟩
  simpa only [image_iUnion] using trace_covers hf hcov

end TopologyByExample.CoverGames
