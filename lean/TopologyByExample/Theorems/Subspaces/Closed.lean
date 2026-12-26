/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CompleteProperties
public import TopologyByExample.Theorems.PolishSpacesProperties

/-!
# Closed pairs in closed subspaces

Disjoint closed sets have disjoint closed images. We can separate them
in the ambient space, then pull the separation back.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

open Set Topology

namespace TopologyByExample.Subspaces

/-- In a closed subspace the ambient closure of a countable set is still in the image. -/
public theorem omegaBounded {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y] {f : Y → X}
    (hf : IsClosedEmbedding f) (h : ∀ s : Set X, s.Countable → IsCompact (closure s)) :
    ∀ s : Set Y, s.Countable → IsCompact (closure s) := by
  intro s hs
  rw [hf.isEmbedding.closure_eq_preimage_closure_image]
  exact hf.isInducing.isCompact_preimage hf.isClosed_range (h _ (hs.image f))

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y] {f : Y → X}

/-- In a closed subspace of an ultraconnected space, any two point closures still meet. -/
public theorem ultraconnected [UltraconnectedSpace X] (hf : IsClosedEmbedding f) :
    UltraconnectedSpace Y := by
  constructor
  intro y z
  have h := UltraconnectedSpace.closure_inter_closure_nonempty (f y) (f z)
  rw [← image_singleton, ← image_singleton, hf.closure_image_eq, hf.closure_image_eq] at h
  obtain ⟨_, ⟨u, hu, rfl⟩, v, hv, he⟩ := h
  exact ⟨u, hu, hf.injective he ▸ hv⟩

/-- A clopen separator of the images restricts to one for the given closed pair. -/
public theorem ultranormal [UltranormalSpace X] (hf : IsClosedEmbedding f) :
    UltranormalSpace Y := by
  constructor
  intro A B ha hb hd
  obtain ⟨U, hu, ha', hb'⟩ := UltranormalSpace.out _ _ (hf.isClosedMap A ha)
    (hf.isClosedMap B hb) (disjoint_image_of_injective hf.injective hd)
  exact ⟨_, hu.preimage hf.continuous, image_subset_iff.mp ha', image_subset_iff.mp hb'⟩

/-- Pulling back a sequence of partitions preserves emptiness of their intersection. -/
public theorem weaklyInfiniteDimensional [WeaklyInfiniteDimensionalSpace X]
    (hf : IsClosedEmbedding f) : WeaklyInfiniteDimensionalSpace Y := by
  constructor
  intro A B h
  obtain ⟨L, hl, he⟩ := WeaklyInfiniteDimensionalSpace.out (fun n ↦ f '' A n) (fun n ↦ f '' B n)
    fun n ↦ ⟨hf.isClosedMap _ (h n).1, hf.isClosedMap _ (h n).2.1,
      disjoint_image_of_injective hf.injective (h n).2.2⟩
  refine ⟨fun n ↦ f ⁻¹' L n, fun n ↦ ?_, by rw [← preimage_iInter, he, preimage_empty]⟩
  obtain ⟨hc, U, V, hu, hv, hd, ha, hb, hsep⟩ := hl n
  exact ⟨hc.preimage hf.continuous, f ⁻¹' U, f ⁻¹' V, hu.preimage hf.continuous,
    hv.preimage hf.continuous, hd.preimage _, image_subset_iff.mp ha, image_subset_iff.mp hb,
    by rw [← preimage_union, hsep, preimage_compl]⟩

end TopologyByExample.Subspaces
