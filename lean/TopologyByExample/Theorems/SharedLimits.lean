/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SharedExtension
public import TopologyByExample.Theorems.ExtensionTransfers
public import TopologyByExample.Theorems.Disconnectedness

/-!
# Scatteredness and limit point compactness of shared extensions

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology TopologicalSpace Filter

namespace TopologyByExample.SharedExtension

variable {X : Type*} [TopologicalSpace X]

/-- The extra points are all isolated. -/
theorem scattered_iff : ScatteredSpace (SharedExtension X) ↔ ScatteredSpace X := by
  constructor
  · intro _
    exact ScatteredSpace.of_injective embedding.injective embedding.continuous
  intro _
  refine scatteredSpace_iff_exists_isolated.mpr fun S hs ↦ ?_
  by_cases h : S ⊆ range base
  · exact ScatteredSpace.exists_isolated_of_isEmbedding embedding.isEmbedding h hs
  obtain ⟨z, hz, ho⟩ := not_subset.mp h
  refine ⟨z, hz, {z}, IsOpen.mem_nhds ?_ rfl, inter_subset_left⟩
  cases z with
  | base x => exact (ho (mem_range_self x)).elim
  | leaf x => exact open_leaf x
  | hub n => exact open_hub n

/-- Any set containing an added point already has an accumulation point in the base. -/
theorem limitPointCompact_iff [Nonempty X] :
    (∀ S : Set (SharedExtension X), S.Infinite → ∃ z, AccPt z (𝓟 S)) ↔
      (∀ S : Set X, S.Infinite → ∃ x, AccPt x (𝓟 S)) := by
  refine ⟨fun h S hs ↦ PointExtension.acc embedding
    (h _ (hs.image embedding.injective.injOn)), fun h S hs ↦ ?_⟩
  by_cases hS : S ⊆ range base
  · have hi : (base ⁻¹' S).Infinite := hs.preimage hS
    obtain ⟨x, hx⟩ := h _ hi
    refine ⟨base x, ?_⟩
    rw [accPt_principal_iff_nhdsWithin, ← mem_closure_iff_nhdsWithin_neBot,
      embedding.isEmbedding.closure_eq_preimage_closure_image] at hx
    rw [accPt_principal_iff_nhdsWithin, ← mem_closure_iff_nhdsWithin_neBot]
    refine closure_mono ?_ hx
    rintro _ ⟨y, ⟨hy, hne⟩, rfl⟩
    exact ⟨hy, fun he ↦ hne (base.inj he)⟩
  obtain ⟨z, hz, hnot⟩ := not_subset.mp hS
  obtain ⟨x, hx⟩ : ∃ x : X, z ⤳ base x := by
    cases z with
    | base y => exact (hnot (mem_range_self y)).elim
    | leaf y => exact ⟨y, specializes_iff_forall_open.mpr fun _ ho hy ↦ (ho.2 y hy).1⟩
    | hub n =>
      obtain ⟨y⟩ := ‹Nonempty X›
      exact ⟨y, specializes_iff_forall_open.mpr fun _ ho hy ↦ (ho.2 y hy).2 n⟩
  refine ⟨base x, ?_⟩
  rw [accPt_principal_iff_nhdsWithin, ← mem_closure_iff_nhdsWithin_neBot]
  exact mem_closure_iff.mpr fun U ho hu ↦
    ⟨z, hx.mem_open ho hu, hz, fun he ↦ hnot ⟨x, Eq.symm he⟩⟩

end TopologyByExample.SharedExtension
