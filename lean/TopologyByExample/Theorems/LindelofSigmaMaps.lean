/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.LindelofSigma

/-!
# Lindelöf Σ-spaces under maps and sums

Compact sets and their network can be transported together.
For a proper map, closedness supplies a neighbourhood downstairs
whose preimage refines a given neighbourhood upstairs.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Function Topology Filter

namespace TopologyByExample.LindelofSigma

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- A countable union of continuous images of Lindelöf Σ-spaces suffices. -/
theorem of_images {ι : Type*} [Countable ι] {A : ι → Type*} [∀ i, TopologicalSpace (A i)]
    (h : ∀ i, LindelofSigma (A i)) (f : ∀ i, A i → X) (hf : ∀ i, Continuous (f i))
    (hs : ∀ x, ∃ i y, f i y = x) : LindelofSigma X := by
  choose N hn hp using h
  refine ⟨⋃ i, Set.image (f i) '' N i, countable_iUnion fun i ↦ (hn i).image _, fun x ↦ ?_⟩
  obtain ⟨i, a, rfl⟩ := hs x
  obtain ⟨K, ha, hk, hK⟩ := hp i a
  refine ⟨_, mem_image_of_mem (f i) ha, hk.image (hf i), fun U hu ↦ ?_⟩
  obtain ⟨V, hv, hkv, hvu⟩ := hK _ ((hf i).tendsto_nhdsSet (mapsTo_image _ _) hu)
  exact ⟨_, mem_iUnion.mpr ⟨i, mem_image_of_mem _ hv⟩, image_mono hkv, image_subset_iff.mpr hvu⟩

/-- Lindelöf Σ-spaces are preserved by continuous surjections. -/
theorem image (h : LindelofSigma X) {f : X → Y} (hf : Continuous f) (hs : Surjective f) :
    LindelofSigma Y :=
  of_images (A := fun _ : Unit ↦ X) (fun _ ↦ h) (fun _ ↦ f) (fun _ ↦ hf)
    (fun y ↦ ⟨(), hs y⟩)

/-- Invariance under homeomorphisms. -/
theorem invariant (e : X ≃ₜ Y) : LindelofSigma X ↔ LindelofSigma Y :=
  ⟨fun h ↦ h.image e.continuous e.surjective,
    fun h ↦ h.image e.symm.continuous e.symm.surjective⟩

/-- Proper inverse images preserve Lindelöf Σ-spaces. -/
theorem preimage (h : LindelofSigma Y) {f : X → Y} (hf : IsProperMap f) :
    LindelofSigma X := by
  obtain ⟨N, hn, h⟩ := h
  refine ⟨Set.preimage f '' N, hn.image _, fun x ↦ ?_⟩
  obtain ⟨K, hx, hk, hK⟩ := h (f x)
  refine ⟨f ⁻¹' K, hx, hf.isCompact_preimage hk, fun U hu ↦ ?_⟩
  rw [← hf.isClosedMap.comap_nhdsSet_eq hf.continuous] at hu
  obtain ⟨V, hv, hvu⟩ := mem_comap.mp hu
  obtain ⟨W, hw, hkw, hwv⟩ := hK V hv
  exact ⟨_, mem_image_of_mem _ hw, preimage_mono hkw, (preimage_mono hwv).trans hvu⟩

/-- A closed embedding suffices for passing to a subspace. -/
theorem of_closedEmbedding (h : LindelofSigma Y) {f : X → Y} (hf : IsClosedEmbedding f) :
    LindelofSigma X :=
  h.preimage hf.isProperMap

/-- The sum condition is equivalent to the pair of summand conditions. -/
theorem sum_iff : LindelofSigma (X ⊕ Y) ↔ LindelofSigma X ∧ LindelofSigma Y := by
  refine ⟨fun h ↦ ⟨h.of_closedEmbedding IsClosedEmbedding.inl,
    h.of_closedEmbedding IsClosedEmbedding.inr⟩, ?_⟩
  rintro ⟨⟨N, hn, hu⟩, ⟨M, hm, hv⟩⟩
  refine ⟨(Set.image Sum.inl '' N) ∪ (Set.image Sum.inr '' M), (hn.image _).union (hm.image _),
    ?_⟩
  rintro (x | y)
  · obtain ⟨K, hx, hk, hK⟩ := hu x
    refine ⟨_, mem_image_of_mem Sum.inl hx, hk.image continuous_inl, fun U hU ↦ ?_⟩
    obtain ⟨V, hV, hs, ht⟩ := hK _ (continuous_inl.tendsto_nhdsSet (mapsTo_image _ _) hU)
    exact ⟨_, .inl (mem_image_of_mem _ hV), image_mono hs, image_subset_iff.mpr ht⟩
  · obtain ⟨K, hy, hk, hK⟩ := hv y
    refine ⟨_, mem_image_of_mem Sum.inr hy, hk.image continuous_inr, fun U hU ↦ ?_⟩
    obtain ⟨V, hV, hs, ht⟩ := hK _ (continuous_inr.tendsto_nhdsSet (mapsTo_image _ _) hU)
    exact ⟨_, .inr (mem_image_of_mem _ hV), image_mono hs, image_subset_iff.mpr ht⟩

end TopologyByExample.LindelofSigma
