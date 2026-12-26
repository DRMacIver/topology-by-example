/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CountableTypeGdelta
public import TopologyByExample.Theorems.CountableTypeProducts
public import TopologyByExample.Theorems.CountableTypeMaps
public import TopologyByExample.Theorems.PolishSpacesProperties
public import TopologyByExample.Theorems.GridProperties
import Mathlib.Tactic.TypeStar

/-!
# Countable type at a point

The pointwise condition has a nonempty compact witness through each
point. We study a single point at a time so that the results apply even
when the condition holds on only a part of the space.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- A point lies in a compact set of countable outer character. -/
def HasCountableTypeAt (x : X) : Prop :=
  ∃ K : Set X, x ∈ K ∧ IsCompact K ∧ (𝓝ˢ K).IsCountablyGenerated

/-- Countable type supplies a witness through each point. -/
theorem CountableTypeSpace.at_point (h : CountableTypeSpace X) (x : X) : HasCountableTypeAt x := by
  obtain ⟨K, hs, hk, hb⟩ := h _ (isCompact_singleton (x := x))
  exact ⟨K, hs rfl, hk, hb⟩

namespace HasCountableTypeAt

variable {x : X}

/-- The local condition yields the nonempty compact witness. -/
theorem exists_compact (h : HasCountableTypeAt x) : HasCompactSetOfCountableCharacter X := by
  obtain ⟨K, hx, hk, hb⟩ := h
  exact ⟨K, ⟨x, hx⟩, hk, hb⟩

/-- The local condition passes forward along continuous open maps. -/
theorem image (h : HasCountableTypeAt x) {f : X → Y} (hc : Continuous f) (ho : IsOpenMap f) :
    HasCountableTypeAt (f x) := by
  obtain ⟨K, hx, hk, hb⟩ := h
  refine ⟨_, mem_image_of_mem _ hx, hk.image hc, ?_⟩
  rw [← ho.map_nhdsSet_eq hc]
  infer_instance

/-- The local condition passes back along proper maps. -/
theorem preimage {f : X → Y} (h : HasCountableTypeAt (f x)) (hp : IsProperMap f) :
    HasCountableTypeAt x := by
  obtain ⟨K, hx, hk, hb⟩ := h
  refine ⟨_, hx, hp.isCompact_preimage hk, ?_⟩
  rw [← hp.isClosedMap.comap_nhdsSet_eq hp.continuous]
  infer_instance

/-- The local condition passes to Gδ subspaces of regular Hausdorff spaces. -/
theorem gδ [RegularSpace Y] [T2Space Y] {e : X → Y} (h : HasCountableTypeAt (e x))
    (he : IsEmbedding e) (hg : IsGδ (range e)) : HasCountableTypeAt x := by
  obtain ⟨L, hx, hl, hb⟩ := h
  obtain ⟨M, hs, hm, hc⟩ := CountableTypeSpace.restrict_to_gδ he hg
    (isCompact_singleton (x := x))
    (by simpa using (show {e x} ⊆ L from singleton_subset_iff.mpr hx))
    hl hb
  exact ⟨M, hs rfl, hm, hc⟩

/-- Two compact witnesses give one through the pair. -/
theorem prod {y : Y} (hx : HasCountableTypeAt x) (hy : HasCountableTypeAt y) :
    HasCountableTypeAt (x, y) := by
  obtain ⟨K, h, hk, hb⟩ := hx
  obtain ⟨L, h', hl, hc⟩ := hy
  refine ⟨K ×ˢ L, ⟨h, h'⟩, hk.prod hl, ?_⟩
  rw [hk.nhdsSet_prod_eq hl]
  infer_instance

/-- The local condition passes to a tuple in a countable product. -/
theorem pi {ι : Type*} [Countable ι] {A : ι → Type*} [∀ i, TopologicalSpace (A i)]
    {z : ∀ i, A i} (h : ∀ i, HasCountableTypeAt (z i)) : HasCountableTypeAt z := by
  choose K hx hk hb using h
  exact ⟨univ.pi K, fun i _ ↦ hx i, isCompact_univ_pi hk, countableCharacter_pi hk hb⟩

end HasCountableTypeAt

namespace HasCompactSetOfCountableCharacter

/-- An isolated point is a witness. -/
theorem of_isolated [HasIsolatedPoint X] : HasCompactSetOfCountableCharacter X := by
  obtain ⟨x, hx⟩ := HasIsolatedPoint.exists_isOpen_singleton (X := X)
  exact of_compact_open (singleton_nonempty x) isCompact_singleton hx

/-- Homogeneity moves one compact witness through every point. -/
theorem at_point [HomogeneousSpace X] (h : HasCompactSetOfCountableCharacter X) (x : X) :
    HasCountableTypeAt x := by
  obtain ⟨K, ⟨y, hy⟩, hk, hb⟩ := h
  obtain ⟨e, rfl⟩ := HomogeneousSpace.out y x
  exact HasCountableTypeAt.image ⟨K, hy, hk, hb⟩ e.continuous e.isOpenMap

end HasCompactSetOfCountableCharacter
end TopologyByExample
