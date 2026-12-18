/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.StarBasic
public import TopologyByExample.Theorems.PrivateCovers
public import TopologyByExample.Theorems.PrivateConvergence

/-!
# Covering properties of private stars

A locally finite open cover has only finitely many members meeting the rays.
These cover the root and every original point, hence all leaves. For point
finiteness one can simply refine on the private extension and add the rays.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample.PrivateStar

open PrivateExtension

variable {X : Type*} [TopologicalSpace X]

/-- A single extra point preserves compactness of the private extension. -/
theorem compact_iff : CompactSpace (PrivateStar X) ↔ CompactSpace X := by
  refine ⟨fun _ ↦ ?_, fun h ↦ ?_⟩
  · exact ⟨base_embedding.isEmbedding.isCompact_iff.mpr
      (by rw [image_univ]; exact base_embedding.isClosed_range.isCompact)⟩
  have hpriv := PrivateExtension.compact_iff.mpr h
  have he : insert root (range (point (X := X))) = univ := by
    ext z
    cases z <;> simp
  exact ⟨he ▸ (isCompact_range embedding.continuous).insert root⟩

/-- Local relative compactness is equivalent to compactness of the base. -/
theorem locallyRelativelyCompact_iff :
    LocallyRelativelyCompactSpace (PrivateStar X) ↔ CompactSpace X := by
  refine ⟨fun h ↦ of_not_not fun hn ↦ not_locallyRelativelyCompact hn h, fun h ↦ ?_⟩
  have hc := compact_iff.mpr h
  exact ⟨fun x ↦ ⟨univ, isOpen_univ, trivial, isClosed_closure.isCompact⟩⟩

/-- A locally finite open cover is already finite on all original points. -/
theorem paracompact_iff : ParacompactSpace (PrivateStar X) ↔ CompactSpace X := by
  classical
  refine ⟨fun h ↦ compact_iff.mp ⟨?_⟩, fun h ↦ ?_⟩
  · refine isCompact_iff_finite_subcover.mpr fun U ho hc ↦ ?_
    obtain ⟨V, hv, hcov, hf, hr⟩ := paracompactSpace_iff_sets.mp h (range U)
      (forall_mem_range.mpr ho) (by rw [sUnion_range]; exact eq_univ_of_univ_subset hc)
    obtain ⟨t, ht, hfin⟩ := hf root
    obtain ⟨W, hw, hwo, hwroot⟩ := mem_nhds_iff.mp ht
    choose f hsub using fun v : V ↦ show ∃ i, v.val ⊆ U i from by
      obtain ⟨_, ⟨i, rfl⟩, hs⟩ := hr _ v.property
      exact ⟨i, hs⟩
    have cover (z : PrivateStar X) : ∃ v : V, z ∈ v.val := by
      obtain ⟨v, hv', hz⟩ := mem_sUnion.mp (hcov.symm ▸ mem_univ z : z ∈ ⋃₀ V)
      exact ⟨⟨v, hv'⟩, hz⟩
    refine ⟨(hfin.image f).toFinset, fun z _ ↦ mem_iUnion₂.mpr ?_⟩
    cases z with
    | root =>
      obtain ⟨v, hv'⟩ := cover root
      exact ⟨f v, (Finite.mem_toFinset _).mpr ⟨v, ⟨_, hv', hw hwroot⟩, rfl⟩, hsub v hv'⟩
    | point z =>
      obtain ⟨v, hv'⟩ := cover (point (base (proj z)))
      have hm := (hv _ v.property).1.2 _ hv' true
      exact ⟨f v, (Finite.mem_toFinset _).mpr ⟨v, ⟨_, hm, hw (hwo.2 hwroot _)⟩, rfl⟩,
        hsub v (expand_subset (hv _ v.property).1 (show z ∈ expand _ from hv'))⟩
  have hc := compact_iff.mpr h
  infer_instance

private theorem lift_refinement {U : Set (Set (PrivateStar X))} (ho : ∀ u ∈ U, IsOpen u)
    (hc : ⋃₀ U = univ)
    (h : ∀ W : Set (Set (PrivateExtension X)), W = (fun u ↦ point ⁻¹' u) '' U →
      (∀ w ∈ W, IsOpen w) → ⋃₀ W = univ →
      ∃ V : Set (Set (PrivateExtension X)), (∀ v ∈ V, IsOpen v) ∧ ⋃₀ V = univ ∧
        (∀ z, {v : V | z ∈ v.val}.Finite) ∧ ∀ v ∈ V, ∃ w ∈ W, v ⊆ w) :
    ∃ V : Set (Set (PrivateStar X)), (∀ v ∈ V, IsOpen v) ∧ ⋃₀ V = univ ∧
      (∀ z, {v : V | z ∈ v.val}.Finite) ∧ ∀ v ∈ V, ∃ u ∈ U, v ⊆ u := by
  have cover (z : PrivateStar X) : ∃ u ∈ U, z ∈ u :=
    mem_sUnion.mp (hc.symm ▸ mem_univ z : z ∈ ⋃₀ U)
  obtain ⟨V, hv, hw, hf, hr⟩ := h _ rfl (by rintro _ ⟨u, hu, rfl⟩; exact (ho u hu).1)
    (eq_univ_of_forall fun z ↦ by
      obtain ⟨u, hu, hz⟩ := cover (point z)
      exact mem_sUnion.mpr ⟨_, mem_image_of_mem _ hu, hz⟩)
  refine ⟨insert rays ((fun v ↦ point '' v) '' V), ?_, eq_univ_of_forall ?_, ?_, ?_⟩
  · rintro _ (rfl | ⟨v, hv', rfl⟩)
    · exact open_rays
    exact open_point (hv v hv')
  · rintro (_ | z)
    · exact mem_sUnion.mpr ⟨rays, Or.inl rfl, Or.inl rfl⟩
    obtain ⟨v, hv', hz⟩ := mem_sUnion.mp (hw.symm ▸ mem_univ z : z ∈ ⋃₀ V)
    exact mem_sUnion.mpr ⟨_, Or.inr (mem_image_of_mem _ hv'), mem_image_of_mem _ hz⟩
  · intro z
    apply Set.Finite.of_finite_image (f := Subtype.val) _ Subtype.val_injective.injOn
    cases z with
    | root =>
      apply (finite_singleton rays).subset
      rintro _ ⟨⟨_, (rfl | ⟨v, hv', rfl⟩)⟩, hz, rfl⟩
      · rfl
      simp at hz
    | point z =>
      apply (((hf z).image (fun v : V ↦ point '' v.val)).insert rays).subset
      rintro _ ⟨⟨_, (rfl | ⟨v, hv', rfl⟩)⟩, hz, rfl⟩
      · exact Or.inl rfl
      obtain ⟨y, hy, he⟩ := hz
      cases point.inj he
      exact Or.inr ⟨⟨v, hv'⟩, hy, rfl⟩
  rintro _ (rfl | ⟨v, hv', rfl⟩)
  · obtain ⟨u, hu, hz⟩ := cover root
    exact ⟨u, hu, rays_subset (ho u hu) hz⟩
  obtain ⟨_, ⟨u, hu, rfl⟩, hs⟩ := hr v hv'
  exact ⟨u, hu, image_subset_iff.mpr hs⟩

/-- Metacompactness is preserved and reflected. -/
theorem metacompact_iff : MetacompactSpace (PrivateStar X) ↔ MetacompactSpace X := by
  refine ⟨fun _ ↦ base_embedding.metacompactSpace, fun h ↦ ⟨fun U ho hc ↦ ?_⟩⟩
  exact lift_refinement ho hc fun W _ ↦
    (PrivateExtension.metacompact_iff.mpr h).pointFinite_refinement W

/-- Countable metacompactness is preserved and reflected. -/
theorem countablyMetacompact_iff :
    CountablyMetacompactSpace (PrivateStar X) ↔ CountablyMetacompactSpace X := by
  refine ⟨fun _ ↦ base_embedding.countablyMetacompactSpace, fun h ↦ ⟨fun U hu ho hc ↦ ?_⟩⟩
  exact lift_refinement ho hc fun W he ↦
    (PrivateExtension.countablyMetacompact_iff.mpr h).pointFinite_refinement W (he ▸ hu.image _)

end TopologyByExample.PrivateStar
