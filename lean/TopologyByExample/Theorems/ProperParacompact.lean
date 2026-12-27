/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Compactness.Paracompact
public import Mathlib.Topology.Maps.Proper.Basic
import Mathlib.Topology.Compactness.LocallyFinite
import Mathlib.Topology.ShrinkingLemma

/-!
# Paracompactness under proper surjections

Locally finite closed refinements descend along a proper surjection.
Use a second such refinement to enlarge the first one to a locally
finite open cover.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Topology Filter

universe u v

namespace TopologyByExample

variable {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y] {p : X → Y}

/-- Under a proper map, the images of a locally finite family are locally finite. -/
theorem locallyFinite_image_of_proper {ι : Type*} {F : ι → Set X}
    (hp : IsProperMap p) (hf : LocallyFinite F) :
    LocallyFinite (fun i ↦ p '' F i) := by
  intro y
  let A := {i | (closure (F i) ∩ p ⁻¹' {y}).Nonempty}
  have hA : A.Finite :=
    hf.closure.finite_nonempty_inter_compact (hp.isCompact_preimage isCompact_singleton)
  let B := ⋃ i : (Aᶜ : Set ι), closure (F i)
  have hb : IsClosed B :=
    (hf.closure.comp_injective (Subtype.val_injective (p := fun i ↦ i ∈ Aᶜ))).isClosed_iUnion
      fun _ ↦ isClosed_closure
  have hy : y ∉ p '' B := by
    rintro ⟨x, hx, he⟩
    obtain ⟨i, hi⟩ := mem_iUnion.mp hx
    exact i.property ⟨x, hi, he⟩
  refine ⟨(p '' B)ᶜ, (hp.isClosedMap B hb).compl_mem_nhds hy, hA.subset ?_⟩
  rintro i ⟨z, ⟨x, hx, rfl⟩, hz⟩
  exact by_contra fun hi ↦ hz (mem_image_of_mem p
    (mem_iUnion.mpr ⟨⟨i, hi⟩, subset_closure hx⟩))

/-- A space is paracompact if each open cover has a locally finite closed
refinement indexed by the same labels. -/
theorem paracompact_of_closed_refinements
    (h : ∀ {ι : Type v} (U : ι → Set Y), (∀ i, IsOpen (U i)) → (⋃ i, U i) = univ →
      ∃ F : ι → Set Y, (∀ i, IsClosed (F i)) ∧ (⋃ i, F i) = univ ∧
        LocallyFinite F ∧ ∀ i, F i ⊆ U i) :
    ParacompactSpace Y := by
  constructor
  intro ι U ho hc
  obtain ⟨F, -, hcov, hf, hs⟩ := h U ho hc
  choose W hw hwf using hf
  have hc' : ⋃ y, interior (W y) = univ := eq_univ_of_forall fun y ↦
    mem_iUnion.mpr ⟨y, mem_interior_iff_mem_nhds.mpr (hw y)⟩
  obtain ⟨G, hg, hcov', hf', hs'⟩ := h (fun y ↦ interior (W y)) (fun _ ↦ isOpen_interior) hc'
  let V (i : ι) := U i ∩ {z | ∀ y, z ∈ G y → (F i ∩ W y).Nonempty}
  refine ⟨ι, V, ?_, ?_, ?_, fun i ↦ ⟨i, inter_subset_left⟩⟩
  · intro i
    refine (ho i).inter (isOpen_iff_mem_nhds.mpr fun z hz ↦ ?_)
    filter_upwards [hf'.eventually_subset hg z] with x hx y hy
    exact hz y (hx hy)
  · refine eq_univ_of_forall fun z ↦ ?_
    obtain ⟨i, hi⟩ := mem_iUnion.mp (hcov.symm.subset (mem_univ z))
    exact mem_iUnion.mpr ⟨i, hs i hi, fun y hy ↦ ⟨z, hi, interior_subset (hs' y hy)⟩⟩
  · intro z
    obtain ⟨T, ht, htf⟩ := hf' z
    refine ⟨T, ht, (htf.biUnion fun y _ ↦ hwf y).subset ?_⟩
    rintro i ⟨x, hx, hxt⟩
    obtain ⟨y, hy⟩ := mem_iUnion.mp (hcov'.symm.subset (mem_univ x))
    exact mem_iUnion₂.mpr ⟨y, ⟨x, hy, hxt⟩, hx.2 y hy⟩

/-- A proper surjective image of a normal paracompact space is paracompact. -/
theorem paracompact_of_proper_surjective [ParacompactSpace X] [NormalSpace X]
    (hp : IsProperMap p) (hs : Function.Surjective p) : ParacompactSpace Y := by
  apply paracompact_of_closed_refinements
  intro ι U ho hc
  have he : ⋃ i, p ⁻¹' U i = univ := by rw [← preimage_iUnion, hc, preimage_univ]
  obtain ⟨V, hv, hv', hf, hsub⟩ :=
    precise_refinement _ (fun i ↦ (ho i).preimage hp.continuous) he
  obtain ⟨F, hcov, hcl, hs'⟩ := exists_iUnion_eq_closed_subset hv hf.point_finite hv'
  refine ⟨fun i ↦ p '' F i, fun i ↦ hp.isClosedMap _ (hcl i), ?_,
    locallyFinite_image_of_proper hp (hf.subset hs'), ?_⟩
  · rw [← image_iUnion, hcov, image_univ, hs.range_eq]
  · exact fun i ↦ image_subset_iff.mpr ((hs' i).trans (hsub i))

end TopologyByExample
