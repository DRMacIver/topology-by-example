/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PrivateStar
public import TopologyByExample.Theorems.PrivateSeparation
public import TopologyByExample.Theorems.DomainTheoryProperties

/-!
# Coherence of a private star

Over an anticompact space, a compact saturated set is finite or differs from
the rays by finitely many points. Conversely, the saturation of a compact set
of original points meets the rays in isolated leaves.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample.PrivateStar

open PrivateExtension

variable {X : Type*} [TopologicalSpace X]

private theorem compact_ray_set : IsCompact (rays (X := X)) := by
  have he : rays = saturation ({root} : Set (PrivateStar X)) := by
    refine Subset.antisymm (fun _ hz U hu ↦ rays_subset hu.1 (hu.2 rfl) hz) ?_
    exact fun _ hz ↦ hz _ ⟨open_rays, singleton_subset_iff.mpr (Or.inl rfl)⟩
  rw [he]
  exact isCompact_saturation_singleton _

private theorem finite_away (h : AnticompactSpace X) {K : Set (PrivateStar X)}
    (hk : IsCompact K) (hr : root ∉ K) : K.Finite := by
  have he : point '' (point ⁻¹' K) = K := by
    refine Subset.antisymm (image_preimage_subset _ _) ?_
    rintro (_ | z) hz
    · exact (hr hz).elim
    exact ⟨z, hz, rfl⟩
  have hc : IsCompact (point ⁻¹' K) := embedding.isEmbedding.isCompact_iff.mpr (he.symm ▸ hk)
  exact he ▸ ((PrivateExtension.anticompact_iff.mpr h).finite_of_isCompact _ hc).image point

private theorem rays_of_root {K : Set (PrivateStar X)} (hs : IsSaturated K)
    (hr : root ∈ K) : rays ⊆ K := by
  rw [← show saturation K = K from hs]
  exact fun _ hz _ hu ↦ rays_subset hu.1 (hu.2 hr) hz

/-- Coherence is equivalent to finiteness of compact subsets of the original space. -/
theorem coherent_iff : CoherentSpace (PrivateStar X) ↔ AnticompactSpace X := by
  constructor
  · intro h
    refine ⟨fun S hs ↦ ?_⟩
    let K := saturation ((point ∘ base) '' S)
    have hk : IsCompact K := IsCompact.saturation (hs.image base_embedding.continuous)
    have hc := h.isCompact_inter rays K compact_ray_set (IsOpen.isSaturated open_rays)
      hk (isSaturated_saturation _)
    have cover : rays ∩ K ⊆ ⋃ x : X, {point (leaf x true)} := by
      rintro z ⟨(rfl | ⟨x, rfl⟩), hz⟩
      · have hm : root ∈ range (point (X := X)) :=
          hz _ ⟨embedding.isOpen_range, by rintro _ ⟨y, _, rfl⟩; exact mem_range_self _⟩
        simp at hm
      exact mem_iUnion.mpr ⟨x, rfl⟩
    obtain ⟨F, hf⟩ := hc.elim_finite_subcover _ (fun x ↦ open_singleton x true) cover
    refine F.finite_toSet.subset fun x hx ↦ ?_
    have hm : point (leaf x true) ∈ K := fun _ hu ↦ hu.1.1.2 x (hu.2 ⟨x, hx, rfl⟩) true
    obtain ⟨y, hy, he⟩ := mem_iUnion₂.mp (hf ⟨Or.inr ⟨x, rfl⟩, hm⟩)
    exact (leaf.inj (point.inj he)).1.symm ▸ hy
  intro h
  refine ⟨fun K L hk sk hl sl ↦ ?_⟩
  by_cases hr : root ∈ K
  · by_cases hr' : root ∈ L
    · have hsub := subset_inter (rays_of_root sk hr) (rays_of_root sl hr')
      have hf : (K \ rays).Finite :=
        finite_away h (hk.inter_right open_rays.isClosed_compl) (fun e ↦ e.2 (Or.inl rfl))
      have hi : ((K ∩ L) \ rays).Finite := hf.subset fun _ hz ↦ ⟨hz.1.1, hz.2⟩
      exact sdiff_union_of_subset hsub ▸ hi.isCompact.union compact_ray_set
    exact ((finite_away h hl hr').subset inter_subset_right).isCompact
  exact ((finite_away h hk hr).subset inter_subset_left).isCompact

end TopologyByExample.PrivateStar
