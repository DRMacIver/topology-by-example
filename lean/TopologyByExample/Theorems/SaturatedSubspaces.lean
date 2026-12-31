/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.DomainTheoryProperties
public import Mathlib.Topology.Maps.Proper.Basic
import Mathlib.Tactic.TypeStar

/-!
# Saturated sets and induced topologies

For a map inducing the topology on its domain, each saturated set is a union
of fibres. If the range is saturated, the images of saturated sets are again
saturated. This lets us test coherence and well-filteredness in the codomain
without assuming injectivity. For embeddings with locally closed range, see
`Theorems/Subspaces/Saturation`. Coherence also descends along a continuous surjection
for which preimages of compact sets are compact.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology

namespace TopologyByExample

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y] {f : X → Y}

/-- A continuous preimage of a saturated set is saturated. -/
theorem IsSaturated.preimage {S : Set Y} (hs : IsSaturated S) (hf : Continuous f) :
    IsSaturated (f ⁻¹' S) :=
  isSaturated_iff_forall_specLE.mpr fun _ hx _ h ↦
    isSaturated_iff_forall_specLE.mp hs _ hx _ (h.map hf)

/-- A saturated set in an induced topology is a union of fibres. -/
theorem IsSaturated.preimage_image {S : Set X} (hs : IsSaturated S) (hf : IsInducing f) :
    f ⁻¹' (f '' S) = S := by
  refine Subset.antisymm ?_ (subset_preimage_image _ _)
  rintro x ⟨a, ha, h⟩
  refine isSaturated_iff_forall_specLE.mp hs a ha x (specLE_iff_specializes.mpr
    (hf.specializes_iff.mp ?_))
  rw [h]

omit [TopologicalSpace X] in
/-- A range is saturated exactly when it contains all generizations of its points. -/
theorem isSaturated_range_iff :
    IsSaturated (range f) ↔ ∀ x y, SpecLE (f x) y → y ∈ range f := by
  rw [isSaturated_iff_forall_specLE, forall_mem_range]

/-- Images under inducing maps with saturated range preserve saturation. -/
theorem IsSaturated.image {S : Set X} (hs : IsSaturated S) (hf : IsInducing f)
    (hr : IsSaturated (range f)) : IsSaturated (f '' S) := by
  apply isSaturated_iff_forall_specLE.mpr
  rintro _ ⟨a, ha, rfl⟩ b h
  obtain ⟨x, rfl⟩ := isSaturated_range_iff.mp hr a b h
  exact mem_image_of_mem f (isSaturated_iff_forall_specLE.mp hs a ha x
    (specLE_iff_specializes.mpr (hf.specializes_iff.mp (specLE_iff_specializes.mp h))))

/-- Coherence passes to induced topologies with saturated range. -/
theorem CoherentSpace.of_saturated_range [CoherentSpace Y] (hf : IsInducing f)
    (hr : IsSaturated (range f)) : CoherentSpace X where
  isCompact_inter K L hk sk hl sl := by
    rw [hf.isCompact_iff, ← sl.preimage_image hf, image_inter_preimage]
    exact CoherentSpace.isCompact_inter _ _ (hk.image hf.continuous) (sk.image hf hr)
      (hl.image hf.continuous) (sl.image hf hr)

/-- Coherence descends along a continuous surjection whose compact sets have compact
preimages. The map need not be closed. -/
theorem CoherentSpace.of_surjective [CoherentSpace X] (hf : Continuous f)
    (hs : Function.Surjective f) (hc : ∀ {K : Set Y}, IsCompact K → IsCompact (f ⁻¹' K)) :
    CoherentSpace Y where
  isCompact_inter K L hk sk hl sl := by
    have h := CoherentSpace.isCompact_inter _ _ (hc hk) (sk.preimage hf) (hc hl) (sl.preimage hf)
    rw [← preimage_inter] at h
    simpa only [image_preimage_eq _ hs] using h.image hf

/-- Well-filteredness passes to induced topologies with saturated range. -/
theorem WellFilteredSpace.of_saturated_range [WellFilteredSpace Y] (hf : IsInducing f)
    (hr : IsSaturated (range f)) : WellFilteredSpace X where
  exists_subset_of_sInter_subset 𝒦 hne hd hk U hu hsub := by
    obtain ⟨O, ho, rfl⟩ := hf.isOpen_iff.mp hu
    have hcov : ⋂₀ (image f '' 𝒦) ⊆ O := by
      intro y hy
      obtain ⟨K, hK⟩ := hne
      obtain ⟨x, -, rfl⟩ := hy _ (mem_image_of_mem _ hK)
      apply hsub
      intro L hL
      rw [← (hk L hL).2.preimage_image hf]
      exact hy _ (mem_image_of_mem _ hL)
    obtain ⟨_, ⟨K, hK, rfl⟩, h⟩ := WellFilteredSpace.exists_subset_of_sInter_subset
      (image f '' 𝒦) (hne.image _) (hd.mono_comp fun _ _ h ↦ image_mono h)
      (forall_mem_image.mpr fun L hL ↦
        ⟨(hk L hL).1.image hf.continuous, (hk L hL).2.image hf hr⟩) O ho hcov
    exact ⟨K, hK, image_subset_iff.mp h⟩

/-- Open subspaces of coherent spaces are coherent. -/
theorem CoherentSpace.of_isOpenEmbedding [CoherentSpace Y] (hf : IsOpenEmbedding f) :
    CoherentSpace X :=
  .of_saturated_range hf.isInducing (IsOpen.isSaturated hf.isOpen_range)

/-- Open subspaces of well-filtered spaces are well-filtered. -/
theorem WellFilteredSpace.of_isOpenEmbedding [WellFilteredSpace Y] (hf : IsOpenEmbedding f) :
    WellFilteredSpace X :=
  .of_saturated_range hf.isInducing (IsOpen.isSaturated hf.isOpen_range)

/-- A filtered family of compact saturated sets whose intersection lies in an open
set already has a member with this containment after pullback to a well-filtered
space along a proper map. -/
theorem WellFilteredSpace.exists_preimage_subset [WellFilteredSpace X] (hf : IsProperMap f)
    {𝒦 : Set (Set Y)} (hne : 𝒦.Nonempty) (hd : DirectedOn (· ⊇ ·) 𝒦)
    (hk : ∀ K ∈ 𝒦, IsCompact K ∧ IsSaturated K) {U : Set Y} (hu : IsOpen U)
    (hsub : ⋂₀ 𝒦 ⊆ U) : ∃ K ∈ 𝒦, f ⁻¹' K ⊆ f ⁻¹' U := by
  obtain ⟨_, ⟨K, hK, rfl⟩, h⟩ := WellFilteredSpace.exists_subset_of_sInter_subset
    (preimage f '' 𝒦) (hne.image _) (hd.mono_comp fun _ _ h ↦ preimage_mono h)
    (forall_mem_image.mpr fun L hL ↦
      ⟨hf.isCompact_preimage (hk L hL).1, (hk L hL).2.preimage hf.continuous⟩)
    _ (hu.preimage hf.continuous) fun _ hx ↦ hsub fun L hL ↦ hx _ (mem_image_of_mem _ hL)
  exact ⟨K, hK, h⟩

end TopologyByExample
