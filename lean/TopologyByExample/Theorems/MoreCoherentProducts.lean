/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.DomainTheoryOperatorTransfers
public import TopologyByExample.Theorems.SmallClasses

/-!
# Coherence of products

A compact saturated subset of an Alexandrov space is a finite union of point
saturations. In products these saturations are rectangles. An anticompact
factor instead gives a decomposition into finitely many compact slices.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- Compact saturated sets in an Alexandrov space are finite unions of point saturations. -/
theorem finite_saturations [AlexandrovDiscrete X] {K : Set X}
    (hc : IsCompact K) (hs : IsSaturated K) :
    ∃ F : Set X, F.Finite ∧ K = ⋃ x ∈ F, saturation ({x} : Set X) := by
  have hcov : K ⊆ ⋃ x ∈ K, saturation ({x} : Set X) :=
    fun x hx ↦ mem_biUnion hx (mem_saturation_singleton x)
  have ho (x : X) : IsOpen (saturation {x}) := isOpen_sInter fun _ hU ↦ hU.1
  obtain ⟨F, hf, hfin, hsub⟩ := hc.elim_finite_subcover_image
    (fun x _ ↦ ho x) hcov
  refine ⟨F, hfin, Subset.antisymm hsub (iUnion₂_subset fun x hx ↦ ?_)⟩
  rw [← show saturation K = K from hs]
  exact fun _ hz U hu ↦ hz U ⟨hu.1, singleton_subset_iff.mpr (hu.2 (hf hx))⟩

private theorem compact_principal_inter [CoherentSpace X] (x y : X) :
    IsCompact (saturation {x} ∩ saturation {y}) :=
  CoherentSpace.isCompact_inter _ _ (isCompact_saturation_singleton _)
    (isSaturated_saturation _) (isCompact_saturation_singleton _) (isSaturated_saturation _)

/-- A product of two coherent Alexandrov spaces is coherent. -/
theorem coherentSpace_prod_of_alexandrov [AlexandrovDiscrete X] [CoherentSpace X]
    [AlexandrovDiscrete Y] [CoherentSpace Y] : CoherentSpace (X × Y) := by
  refine ⟨fun K L hk sk hl sl ↦ ?_⟩
  obtain ⟨F, hf, he⟩ := finite_saturations hk sk
  obtain ⟨G, hg, hg'⟩ := finite_saturations hl sl
  rw [he, hg', iUnion₂_inter]
  refine hf.isCompact_biUnion fun a _ ↦ ?_
  rw [inter_iUnion₂]
  refine hg.isCompact_biUnion fun b _ ↦ ?_
  rw [saturation_singleton_prod, saturation_singleton_prod, prod_inter_prod]
  exact (compact_principal_inter a.1 b.1).prod (compact_principal_inter a.2 b.2)

/-- A product with an anticompact right factor preserves coherence. -/
theorem coherentSpace_prod_of_anticompact_right [CoherentSpace X] [AnticompactSpace Y] :
    CoherentSpace (X × Y) := by
  refine ⟨fun K L hk sk hl sl ↦ ?_⟩
  have hf := AnticompactSpace.finite_of_isCompact _ (hk.image continuous_snd)
  have he : K ∩ L = ⋃ y ∈ Prod.snd '' K,
      ({x : X | (x, y) ∈ K} ∩ {x : X | (x, y) ∈ L}) ×ˢ ({y} : Set Y) := by
    ext ⟨x, y⟩
    constructor
    · exact fun h ↦ mem_biUnion (mem_image_of_mem _ h.1) ⟨h, rfl⟩
    intro h
    obtain ⟨z, _, hxy, rfl⟩ := mem_iUnion₂.mp h
    exact hxy
  rw [he]
  refine hf.isCompact_biUnion fun y _ ↦ ?_
  obtain ⟨ha, sa⟩ := isCompact_slice_of_isCompact_isSaturated hk sk y
  obtain ⟨hb, sb⟩ := isCompact_slice_of_isCompact_isSaturated hl sl y
  exact (CoherentSpace.isCompact_inter _ _ ha sa hb sb).prod isCompact_singleton

/-- A product with an anticompact left factor preserves coherence. -/
theorem coherentSpace_prod_of_anticompact_left [AnticompactSpace X] [CoherentSpace Y] :
    CoherentSpace (X × Y) :=
  (Homeomorph.coherentSpace_iff (_root_.Homeomorph.prodComm X Y)).mpr
    coherentSpace_prod_of_anticompact_right

end TopologyByExample
