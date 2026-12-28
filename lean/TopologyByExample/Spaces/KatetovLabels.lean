/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.JoinedGolombExamples
public import TopologyByExample.Operators.KatetovExtension

/-!
# Labelled Golomb sheets in the Katětov extension

The layer over one is closed with dense open complement. This keeps
it closed after adding the free traces.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology

namespace TopologyByExample.JoinedGolomb

open ArithProgSpace GolombSpace KatetovExtension

variable {Y : Type*} [Nonempty Y] [TopologicalSpace Y]

private theorem dense_compl_layer : Dense (range (layer one : Y → Space Y))ᶜ := by
  refine dense_iff_inter_open.mpr fun U ho hn ↦ ?_
  by_contra h
  have hs : U ⊆ range (layer one : Y → Space Y) :=
    fun _ hx ↦ by_contra fun he ↦ h ⟨_, hx, he⟩
  obtain ⟨z, hz⟩ := hn
  obtain ⟨i, rfl⟩ := hs hz
  have he : sheet i ⁻¹' U = {one} := by
    refine Subset.antisymm ?_ (singleton_subset_iff.mpr hz)
    intro n hn
    obtain ⟨j, hj⟩ := hs hn
    exact congrArg Space.num hj.symm
  exact GolombSpace.not_hasIsolatedPoint ⟨one, he ▸ ho.1 i⟩

/-- The horizontal label space over one remains closed in the extension. -/
theorem closedEmbedding_extension :
    IsClosedEmbedding (base ∘ (layer one : Y → Space Y)) := by
  refine ⟨embedding.isEmbedding.comp closedEmbedding.isEmbedding, ?_⟩
  rw [range_comp]
  have ho := (closedEmbedding (Y := Y)).isClosedMap.isClosed_range.isOpen_compl
  have he : base ⁻¹' (base '' range (layer one : Y → Space Y))ᶜ = (range (layer one))ᶜ := by
    rw [preimage_compl, embedding.injective.preimage_image]
  refine isOpen_compl_iff.mp ⟨he.symm ▸ ho, fun p _ ↦ ?_⟩
  rw [he]
  exact p.mem_iff.mpr ⟨ho, p.supported.choose_spec.1 _ ho dense_compl_layer⟩

theorem extension_nontrivial : Nontrivial (KatetovExtension Example) :=
  nontrivial_iff.mpr inferInstance

theorem extension_nonempty : Nonempty (KatetovExtension Example) :=
  ⟨base (Classical.arbitrary Example)⟩

/-- The Cantor column limit is closed in the extension. -/
theorem extension_not_countablyMetacompact :
    ¬ CountablyMetacompactSpace (KatetovExtension Example) := by
  intro h
  have he := (closedEmbedding_extension (Y := Labels)).comp
    (IsClosedEmbedding.inl.comp IsClosedEmbedding.inl)
  exact ColumnLimit.not_countablyMetacompact he.countablyMetacompactSpace

/-- The refined limit level is closed in the extension. -/
theorem extension_not_dSpace : ¬ VanDouwenDSpace (KatetovExtension Example) := by
  intro h
  have he := (closedEmbedding_extension (Y := Labels)).comp
    (IsClosedEmbedding.inl.comp (IsClosedEmbedding.inr.comp IsClosedEmbedding.inl))
  exact RefinedLimitLevel.not_dSpace (h.of_closedEmbedding he)

end TopologyByExample.JoinedGolomb
