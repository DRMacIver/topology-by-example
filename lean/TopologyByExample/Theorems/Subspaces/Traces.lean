/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Cardinals.Basic
public import TopologyByExample.Theorems.PiBases
public import TopologyByExample.Theorems.SeparationMore

/-!
# Traces of open sets

For an open image we can work inside it. For a dense image every nonempty
open set has nonempty trace. In particular disjoint open traces come from
disjoint open sets, and regular open sets have regular open traces.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample.Subspaces

open Cardinals

universe u

/-- The trace of a dense set gives the same upper bound on density in an open subspace. -/
theorem density_open {X Y : Type u} [TopologicalSpace X] [TopologicalSpace Y] {f : Y → X}
    (hf : IsOpenEmbedding f) : density Y ≤ density X := by
  rw [density_le_iff (aleph0_le_density X)]
  obtain ⟨D, hd, hc⟩ := exists_dense_mk_le_density X
  let g : ↥(f ⁻¹' D) → D := fun y ↦ ⟨f y, y.property⟩
  have hi : Function.Injective g :=
    fun _ _ he ↦ Subtype.ext (hf.injective (congrArg Subtype.val he))
  exact ⟨_, hd.preimage hf.isOpenMap, (Cardinal.mk_le_of_injective hi).trans hc⟩

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y] {f : Y → X}

/-- Keep the nonempty traces of an ambient π-base in an open subspace. -/
theorem piWeight_open [h : CountablePiWeight X] (hf : IsOpenEmbedding f) : CountablePiWeight Y := by
  obtain ⟨B, ⟨ho, hr⟩, hc⟩ := h.out
  refine ⟨{v ∈ preimage f '' B | v.Nonempty}, ⟨?_, ?_⟩, (hc.image _).mono (sep_subset _ _)⟩
  · rintro _ ⟨⟨u, hu, rfl⟩, hne⟩
    exact ⟨(ho _ hu).1.preimage hf.continuous, hne⟩
  intro U hu hne
  obtain ⟨V, hv, hsub⟩ := hr _ (hf.isOpenMap _ hu) (hne.image f)
  obtain ⟨x, hx⟩ := (ho V hv).2
  obtain ⟨y, -, rfl⟩ := hsub hx
  exact ⟨_, ⟨mem_image_of_mem _ hv, ⟨y, hx⟩⟩,
    (preimage_mono hsub).trans (hf.injective.preimage_image U).subset⟩

/-- Restrict a local π-base to an open neighbourhood. -/
theorem piCharacter_open [h : CountablePiCharacter X] (hf : IsOpenEmbedding f) :
    CountablePiCharacter Y := by
  constructor
  intro y
  obtain ⟨B, ⟨ho, hr⟩, hc⟩ := h.out (f y)
  refine ⟨{v ∈ preimage f '' B | v.Nonempty}, ⟨?_, ?_⟩, (hc.image _).mono (sep_subset _ _)⟩
  · rintro _ ⟨⟨u, hu, rfl⟩, hne⟩
    exact ⟨(ho _ hu).1.preimage hf.continuous, hne⟩
  intro U hu hy
  obtain ⟨V, hv, hsub⟩ := hr _ (hf.isOpenMap _ hu) (mem_image_of_mem f hy)
  obtain ⟨x, hx⟩ := (ho V hv).2
  obtain ⟨z, -, rfl⟩ := hsub hx
  exact ⟨_, ⟨mem_image_of_mem _ hv, ⟨z, hx⟩⟩,
    (preimage_mono hsub).trans (hf.injective.preimage_image U).subset⟩

/-- All members of a π-base meet a dense image. -/
theorem piWeight_dense [h : CountablePiWeight X] (hf : IsEmbedding f) (hd : DenseRange f) :
    CountablePiWeight Y := by
  obtain ⟨B, ⟨ho, hr⟩, hc⟩ := h.out
  refine ⟨preimage f '' B, ⟨?_, ?_⟩, hc.image _⟩
  · rintro _ ⟨V, hv, rfl⟩
    obtain ⟨_, hm, y, rfl⟩ := hd.inter_open_nonempty V (ho _ hv).1 (ho _ hv).2
    exact ⟨(ho _ hv).1.preimage hf.continuous, y, hm⟩
  rintro U hu ⟨y, hy⟩
  obtain ⟨W, hw, rfl⟩ := hf.isOpen_iff.mp hu
  obtain ⟨V, hv, hsub⟩ := hr _ hw ⟨f y, hy⟩
  exact ⟨_, mem_image_of_mem _ hv, preimage_mono hsub⟩

/-- Pairwise disjoint nonempty open traces lift to pairwise disjoint nonempty open sets. -/
theorem ccc_dense (hf : IsEmbedding f) (hd : DenseRange f)
    (h : ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id →
      S.Countable) :
    ∀ S : Set (Set Y), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id →
      S.Countable := by
  intro S ho hp
  choose V hv he using fun s : S ↦ hf.isOpen_iff.mp (ho _ s.property).1
  have hc : (range V).Countable := by
    apply h
    · rintro _ ⟨s, rfl⟩
      obtain ⟨y, hy⟩ := (ho _ s.property).2
      exact ⟨hv s, f y, show y ∈ f ⁻¹' V s by rwa [he]⟩
    rintro _ ⟨s, rfl⟩ _ ⟨t, rfl⟩ hne
    apply disjoint_left.mpr
    intro x hs ht
    obtain ⟨_, ⟨hy, hz⟩, y, rfl⟩ := hd.inter_open_nonempty _ ((hv s).inter (hv t)) ⟨x, hs, ht⟩
    exact disjoint_left.mp (hp s.property t.property fun hst ↦ hne (congrArg V (Subtype.ext hst)))
      (show y ∈ s.val from he s ▸ (show y ∈ f ⁻¹' V s from hy))
      (show y ∈ t.val from he t ▸ (show y ∈ f ⁻¹' V t from hz))
  apply (hc.image (preimage f)).mono
  intro s hs
  exact ⟨_, mem_range_self (⟨s, hs⟩ : S), he _⟩

/-- A dense embedding pulls regular open sets back to regular open sets. -/
theorem regularOpen_dense (hf : IsEmbedding f) (hd : DenseRange f) {U : Set X}
    (hu : IsRegularOpen U) : IsRegularOpen (f ⁻¹' U) := by
  rw [isRegularOpen_iff]
  refine Subset.antisymm ?_ (interior_maximal subset_closure (hu.isOpen.preimage hf.continuous))
  obtain ⟨V, hv, he⟩ := hf.isOpen_iff.mp (isOpen_interior (s := closure (f ⁻¹' U)))
  have hs : f ⁻¹' V ⊆ f ⁻¹' closure U := by
    rw [he]
    exact interior_subset.trans (closure_minimal (preimage_mono subset_closure)
      (isClosed_closure.preimage hf.continuous))
  have hvu : V ⊆ closure U :=
    (hd.subset_closure_image_preimage_of_isOpen hv).trans
      (closure_minimal (image_subset_iff.mpr hs) isClosed_closure)
  rw [← he]
  exact preimage_mono ((interior_maximal hvu hv).trans (isRegularOpen_iff.mp hu).subset)

/-- A regular open basis restricts to a regular open basis in a dense subspace. -/
theorem semiregular_dense [h : SemiregularSpace X] (hf : IsEmbedding f) (hd : DenseRange f) :
    SemiregularSpace Y := by
  rw [semiregularSpace_iff_isRegularOpen]
  apply isTopologicalBasis_of_isOpen_of_nhds (fun _ hs ↦ IsRegularOpen.isOpen hs)
  intro y U hy hu
  obtain ⟨V, hv, rfl⟩ := hf.isOpen_iff.mp hu
  obtain ⟨W, hw, hm, hs⟩ := h.isTopologicalBasis.exists_subset_of_mem_open hy hv
  exact ⟨_, regularOpen_dense hf hd hw, hm, preimage_mono hs⟩

private theorem semiHausdorff [h : SemiHausdorffSpace X] (hf : IsEmbedding f)
    (pull : ∀ {U}, IsRegularOpen U → IsRegularOpen (f ⁻¹' U)) : SemiHausdorffSpace Y := by
  constructor
  intro y z hne
  obtain ⟨U, hu, hy, hz⟩ := h.out (hf.injective.ne hne)
  exact ⟨_, pull hu, hy, hz⟩

/-- Separation by regular open sets passes to dense subspaces. -/
theorem semiHausdorff_dense [SemiHausdorffSpace X] (hf : IsEmbedding f) (hd : DenseRange f) :
    SemiHausdorffSpace Y :=
  semiHausdorff hf (regularOpen_dense hf hd)

/-- Separation by regular open sets passes to open subspaces. -/
theorem semiHausdorff_open [SemiHausdorffSpace X] (hf : IsOpenEmbedding f) :
    SemiHausdorffSpace Y :=
  semiHausdorff hf.isEmbedding (IsRegularOpen.preimage hf.continuous hf.isOpenMap)

end TopologyByExample.Subspaces
