/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Disconnectedness

/-!
# Hausdorff images of scattered compacta

For any subset of the image, take a minimal closed subset of the domain whose
image covers it. Deleting an isolated point then exposes an isolated point of
the prescribed subset. The compact domain need not be Hausdorff.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample

variable {X Y : Type*} [TopologicalSpace X] [CompactSpace X]

/-- Every subset of the image of a compact space under a map with closed fibres
has a minimal closed set mapping onto at least that subset. -/
theorem exists_minimal_closed_covering {f : X → Y} (hf : ∀ y, IsClosed (f ⁻¹' {y}))
    {s : Set Y} (hs : s ⊆ range f) :
    ∃ K : Set X, Minimal (fun K ↦ IsClosed K ∧ s ⊆ f '' K) K := by
  let S : Set (Set X) := {K | IsClosed K ∧ s ⊆ f '' K}
  have hu : univ ∈ S := ⟨isClosed_univ, by rwa [image_univ]⟩
  refine (zorn_superset_nonempty S ?_ univ hu).imp fun _ h ↦ h.2
  intro C hCS hchain hne
  have : Nonempty C := hne.to_subtype
  refine ⟨⋂ c : C, c.val, ⟨isClosed_iInter (fun c ↦ (hCS c.property).1), ?_⟩,
    fun c hc ↦ iInter_subset (fun d : C ↦ d.val) ⟨c, hc⟩⟩
  intro y hy
  have hc (c : C) : IsClosed (c.val ∩ f ⁻¹' {y}) := (hCS c.property).1.inter (hf y)
  have hd := (show IsChain (· ⊇ ·) C from hchain.symm).directedOn.directed_val
  obtain ⟨x, hx⟩ := IsCompact.nonempty_iInter_of_directed_nonempty_isCompact_isClosed
    (fun c : C ↦ c.val ∩ f ⁻¹' {y})
    (fun c d ↦ by
      obtain ⟨e, hec, hed⟩ := hd c d
      exact ⟨e, inter_subset_inter_left _ hec, inter_subset_inter_left _ hed⟩)
    (fun c ↦ by
      obtain ⟨x, hx, he⟩ := (hCS c.property).2 hy
      exact ⟨x, hx, he⟩) (fun c ↦ (hc c).isCompact) hc
  exact ⟨x, mem_iInter.mpr fun c ↦ (mem_iInter.mp hx c).1,
    (mem_iInter.mp hx ⟨hne.some, hne.some_mem⟩).2⟩

/-- A Hausdorff continuous image of a compact scattered space is scattered. -/
theorem ScatteredSpace.of_continuous_surjective [TopologicalSpace Y] [T2Space Y] [ScatteredSpace X]
    {f : X → Y} (hf : Continuous f) (hs : Function.Surjective f) : ScatteredSpace Y := by
  apply scatteredSpace_iff_exists_isolated.mpr
  intro s hne
  obtain ⟨K, hk⟩ := exists_minimal_closed_covering (f := f)
    (fun y ↦ isClosed_singleton.preimage hf) (s := s) (by rw [hs.range_eq]; exact subset_univ _)
  have hn := (hne.mono hk.prop.2).of_image
  obtain ⟨x, hx, U, hu, hh⟩ := scatteredSpace_iff_exists_isolated.mp
    (inferInstance : ScatteredSpace X) K hn
  obtain ⟨V, hv, ho, hxv⟩ := mem_nhds_iff.mp hu
  have hm : ¬s ⊆ f '' (K \ V) :=
    fun h ↦ (hk.2 ⟨hk.prop.1.sdiff ho, h⟩ sdiff_subset hx).2 hxv
  obtain ⟨y, hy, hy'⟩ := not_subset.mp hm
  have eq (z : Y) (hz : z ∈ s) (hz' : z ∉ f '' (K \ V)) : z = f x := by
    obtain ⟨t, ht, rfl⟩ := hk.prop.2 hz
    exact congrArg f (hh ⟨hv (by_contra fun h ↦ hz' ⟨t, ⟨ht, h⟩, rfl⟩), ht⟩)
  refine ⟨y, hy, _, ((hk.prop.1.sdiff ho).isCompact.image hf).isClosed.isOpen_compl.mem_nhds
    hy', fun z hz ↦ ?_⟩
  exact (eq z hz.2 hz.1).trans (eq y hy hy').symm

end TopologyByExample
