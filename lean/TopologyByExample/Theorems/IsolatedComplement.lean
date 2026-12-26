/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.DenseSets
import Mathlib.Tactic.TypeStar

/-!
# Adding a dense set of isolated points to a closed subspace

The nonisolated part is nowhere dense. Its discreteness characterises
both nodec and submaximality, and the T₁ condition on it characterises
the T₁⁄₂ condition on the whole space.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology

namespace TopologyByExample

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y] {f : X → Y}

/-- A closed nowhere dense subspace in a nodec space is discrete. -/
theorem NodecSpace.discrete_of_embedding (h : NodecSpace Y) (hf : IsEmbedding f)
    (hd : Dense (range f)ᶜ) (hc : IsClosed (range f)) : DiscreteTopology X := by
  have hn := hc.isNowhereDense_iff.mpr (interior_eq_empty_iff_dense_compl.mpr hd)
  refine discreteTopology_iff_forall_isClosed.mpr fun A ↦ ?_
  simpa only [preimage_image_eq A hf.injective] using
    (h _ (hn.mono (image_subset_range f A))).preimage hf.continuous

/-- A closed discrete copy together with isolated points in its complement suffices
for submaximality. -/
theorem SubmaximalSpace.of_isClosedEmbedding (hf : IsClosedEmbedding f)
    (hi : ∀ y ∉ range f, IsOpen ({y} : Set Y)) (h : DiscreteTopology X) : SubmaximalSpace Y := by
  intro A hd
  have hs : Aᶜ ⊆ range f :=
    fun y hy ↦ by_contra fun h ↦ hy (hd.mem_of_isOpen_singleton (hi y h))
  have hc := hf.isClosedMap (f ⁻¹' Aᶜ) (isClosed_discrete _)
  rwa [image_preimage_eq_of_subset hs, isClosed_compl_iff] at hc

/-- Exact nodec criterion for a closed subspace with dense isolated complement. -/
theorem NodecSpace.iff_of_isClosedEmbedding (hf : IsClosedEmbedding f)
    (hd : Dense (range f)ᶜ) (hi : ∀ y ∉ range f, IsOpen ({y} : Set Y)) :
    NodecSpace Y ↔ DiscreteTopology X :=
  ⟨fun h ↦ h.discrete_of_embedding hf.isEmbedding hd hf.isClosed_range,
    fun h ↦ (SubmaximalSpace.of_isClosedEmbedding hf hi h).nodec⟩

/-- Exact submaximality criterion for a closed subspace with dense isolated complement. -/
theorem SubmaximalSpace.iff_of_isClosedEmbedding (hf : IsClosedEmbedding f)
    (hd : Dense (range f)ᶜ) (hi : ∀ y ∉ range f, IsOpen ({y} : Set Y)) :
    SubmaximalSpace Y ↔ DiscreteTopology X :=
  ⟨fun h ↦ (NodecSpace.iff_of_isClosedEmbedding hf hd hi).mp h.nodec,
    of_isClosedEmbedding hf hi⟩

/-- Under the same hypotheses the T₁⁄₂ condition on the whole space amounts to
the T₁ condition on the closed subspace. -/
theorem THalfSpace.iff_of_isClosedEmbedding (hf : IsClosedEmbedding f)
    (hd : Dense (range f)ᶜ) (hi : ∀ y ∉ range f, IsOpen ({y} : Set Y)) :
    THalfSpace Y ↔ T1Space X := by
  constructor
  · intro h
    refine ⟨fun x ↦ ?_⟩
    have hc := (h (f x)).resolve_left fun ho ↦
      hd.mem_of_isOpen_singleton ho (mem_range_self x)
    rw [← preimage_image_eq {x} hf.injective, image_singleton]
    exact hc.preimage hf.continuous
  intro h y
  by_cases hy : y ∈ range f
  · obtain ⟨x, rfl⟩ := hy
    rw [← image_singleton]
    exact Or.inr (hf.isClosedMap _ isClosed_singleton)
  exact Or.inl (hi y hy)

end TopologyByExample
