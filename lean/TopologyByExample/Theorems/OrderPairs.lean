/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.OrderCountablyMetacompact
public import TopologyByExample.Theorems.GoSpaceAndStronglyParacompact
public import TopologyByExample.Theorems.LocalOrder
public import TopologyByExample.Theorems.CompactHausdorffCore
import all TopologyByExample.Theorems.CompactHausdorffCore
public import TopologyByExample.Theorems.SeparationMore

/-!
# Convex neighbourhoods and radial convergence

An open ray on either side of a point need not be part of a basis for the
topology of a GO-space. Convex neighbourhoods suffice both to shrink increasing
open covers and to find converging well-ordered subsets.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Topology Filter TopologicalSpace

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

/-- Subspaces of the real line have convex neighbourhood bases. -/
theorem go_of_real_embedding [h : EmbeddableInRealLine X] : GeneralizedOrderedSpace X := by
  obtain ⟨_, he⟩ := h.out
  have := generalizedOrdered_of_orderable (X := ℝ) ⟨inferInstance, inferInstance⟩
  exact generalizedOrdered_of_embedding he

/-- Open rays and convex neighbourhoods give closed shrinkings in a GO-space. -/
theorem countablyMetacompact_go [h : GeneralizedOrderedSpace X] : CountablyMetacompactSpace X := by
  obtain ⟨o, ho⟩ := h.out
  have : ClosedIicTopology X :=
    ⟨fun a ↦ isOpen_compl_iff.mp (by rw [compl_Iic]; exact SatV1.isOpen_Ioi_of_convex_nhds ho a)⟩
  have : ClosedIciTopology X :=
    ⟨fun a ↦ isOpen_compl_iff.mp (by rw [compl_Ici]; exact SatV1.isOpen_Iio_of_convex_nhds ho a)⟩
  exact countablyMetacompactSpace_of_exists_closed_shrinking
    (exists_closed_shrinking_of_convex_basis ho)

/-- A cofinal well-ordered subset converges from the left, or dually from the right. -/
theorem radial_go [h : GeneralizedOrderedSpace X] : RadialSpace X := by
  constructor
  intro A x hx
  obtain ⟨o, ho⟩ := h.out
  by_cases hxA : x ∈ A
  · exact exists_wellOrdered_subset_of_net (I := Unit) (f := fun _ ↦ x)
      (fun _ ↦ hxA) tendsto_const_nhds
  have hsplit : x ∈ closure (A ∩ Iio x) ∨ x ∈ closure (A ∩ Ioi x) := by
    change x ∈ closure (A ∩ Iio x) ∪ closure (A ∩ Ioi x)
    rw [← closure_union]
    refine closure_mono ?_ hx
    intro y hy
    rcases lt_trichotomy y x with hl | rfl | hr
    · exact Or.inl ⟨hy, hl⟩
    · exact (hxA hy).elim
    · exact Or.inr ⟨hy, hr⟩
  rcases hsplit with hl | hr
  · obtain ⟨S, hSA, hne, hwf, hcof⟩ := CompactHausdorff.exists_cofinal_wellFounded
      (A ∩ Iio x) (closure_nonempty_iff.mp ⟨x, hl⟩)
    have : Nonempty S := hne.to_subtype
    refine ⟨S, inferInstance, inferInstance, hwf, hSA.trans inter_subset_left, ?_⟩
    rw [tendsto_def]
    intro V hv
    obtain ⟨U, hu, hc, hs⟩ := ho x V hv
    obtain ⟨a, ha, ha'⟩ := mem_closure_iff_nhds.mp hl U hu
    obtain ⟨b, hb, hab⟩ := hcof a ha'
    exact mem_atTop_sets.mpr ⟨⟨b, hb⟩, fun c hbc ↦ hs
      (hc.out ha (mem_of_mem_nhds hu) ⟨hab.trans hbc, le_of_lt (hSA c.property).2⟩)⟩
  · let B : Set Xᵒᵈ := OrderDual.toDual '' (A ∩ Ioi x)
    obtain ⟨S, hSA, hne, hwf, hcof⟩ := CompactHausdorff.exists_cofinal_wellFounded B
      ((closure_nonempty_iff.mp ⟨x, hr⟩).image _)
    have : Nonempty S := hne.to_subtype
    have mem (c : S) : OrderDual.ofDual c.val ∈ A ∩ Ioi x := by
      obtain ⟨a, ha, he⟩ := hSA c.property
      rw [← he]
      exact ha
    refine exists_wellOrdered_subset_of_net (I := S) (f := fun c ↦ OrderDual.ofDual c.val)
      (fun c ↦ (mem c).1) ?_
    rw [tendsto_def]
    intro V hv
    obtain ⟨U, hu, hc, hs⟩ := ho x V hv
    obtain ⟨a, ha, ha'⟩ := mem_closure_iff_nhds.mp hr U hu
    obtain ⟨b, hb, hab⟩ := hcof _ (mem_image_of_mem OrderDual.toDual ha')
    exact mem_atTop_sets.mpr ⟨⟨b, hb⟩, fun c hbc ↦ hs
      (hc.out (mem_of_mem_nhds hu) ha ⟨le_of_lt (mem c).2, hab.trans hbc⟩)⟩

/-- Compute the closure point in an orderable neighbourhood. -/
theorem radial_local_order [h : LocallyOrderableSpace X] : RadialSpace X := by
  constructor
  intro A x hx
  obtain ⟨U, hu, ho⟩ := h.out x
  let y : U := ⟨x, mem_of_mem_nhds hu⟩
  have hy : y ∈ closure (Subtype.val ⁻¹' A) := by
    rw [IsInducing.subtypeVal.closure_eq_preimage_closure_image, image_preimage_eq_inter_range,
      Subtype.range_val]
    refine mem_closure_iff_nhds.mpr fun W hw ↦ ?_
    obtain ⟨a, ⟨ha, hau⟩, ha'⟩ := mem_closure_iff_nhds.mp hx _ (inter_mem hw hu)
    exact ⟨a, ha, ha', hau⟩
  obtain ⟨S, hne, o, hwf, hS, ht⟩ :=
    (CompactHausdorff.linearlyOrderable_radial ho).out _ _ hy
  exact exists_wellOrdered_subset_of_net (I := S) (f := fun z ↦ z.val.val)
    (fun z ↦ hS z.property) (continuous_subtypeVal.continuousAt.tendsto.comp ht)

private theorem clopen_cut [LinearOrder X] [ClosedIciTopology X] [ClosedIicTopology X]
    {x y : X} (hxy : x ≤ y) (h : y ∉ connectedComponent x) :
    ∃ s : Set X, IsClopen s ∧ x ∈ s ∧ y ∉ s := by
  by_contra hn
  apply h
  suffices hp : IsPreconnected (Icc x y) from
    hp.subset_connectedComponent (left_mem_Icc.mpr hxy) (right_mem_Icc.mpr hxy)
  apply isPreconnected_iff_subset_of_disjoint.mpr
  intro U V hu hv hc hd
  have dis : ∀ z ∈ Icc x y, z ∈ U → z ∉ V :=
    fun z hz hzU hzV ↦ Set.notMem_empty z (hd ▸ (show z ∈ Icc x y ∩ (U ∩ V) from
      ⟨hz, hzU, hzV⟩))
  have key (A B : Set X) (ha : IsOpen A) (hb : IsOpen B) (ha' : x ∈ A)
      (hc' : Icc x y ⊆ A ∪ B) (hd' : ∀ z ∈ Icc x y, z ∈ A → z ∉ B) : Icc x y ⊆ A := by
    intro z hz
    by_contra hz'
    have hxz : x < z := lt_of_le_of_ne hz.1 (by rintro rfl; contradiction)
    let W := Iio x ∪ (Iio z ∩ A)
    have hw : Wᶜ = Ioi z ∪ (Ioi x ∩ B) := by
      ext t
      rcases lt_trichotomy t x with ht | rfl | ht
      · simp [W, ht, not_lt.mpr ht.le, not_lt.mpr (ht.trans hxz).le]
      · simp [W, ha', hxz, not_lt.mpr hxz.le]
      · rcases lt_trichotomy t z with htz | rfl | hzt
        · have ht' : t ∈ Icc x y := ⟨ht.le, htz.le.trans hz.2⟩
          have he : t ∉ A ↔ t ∈ B := ⟨(hc' ht').resolve_left, fun h ha ↦ hd' t ht' ha h⟩
          simpa [W, ht, htz, ht.le, not_le.mpr htz, not_lt.mpr ht.le, not_lt.mpr htz.le] using he
        · simp [W, hxz, hxz.le, (hc' hz).resolve_left hz']
        · simp [W, ht, hzt, ht.le, hzt.le]
    have hw' : IsClosed W := isOpen_compl_iff.mp
      (hw.symm ▸ isOpen_Ioi.union (isOpen_Ioi.inter hb))
    apply hn
    exact ⟨W, ⟨hw', isOpen_Iio.union (isOpen_Iio.inter ha)⟩, Or.inr ⟨hxz, ha'⟩,
      fun hy ↦ hy.elim (not_lt.mpr hxy) (fun h ↦ (not_lt.mpr hz.2) h.1)⟩
  rcases hc (left_mem_Icc.mpr hxy) with hx | hx
  · exact Or.inl (key U V hu hv hx hc dis)
  · exact Or.inr (key V U hv hu hx (hc.trans (union_comm _ _).subset)
      fun z hz hzv hzu ↦ dis z hz hzu hzv)

/-- A separation of an interval can be cut off at a point on its other side. -/
theorem quasicomponents_go [h : GeneralizedOrderedSpace X] : ConnectedQuasicomponents X := by
  obtain ⟨o, ho⟩ := h.out
  have : ClosedIicTopology X :=
    ⟨fun a ↦ isOpen_compl_iff.mp (by rw [compl_Iic]; exact SatV1.isOpen_Ioi_of_convex_nhds ho a)⟩
  have : ClosedIciTopology X :=
    ⟨fun a ↦ isOpen_compl_iff.mp (by rw [compl_Ici]; exact SatV1.isOpen_Iio_of_convex_nhds ho a)⟩
  constructor
  intro x y hxy
  rcases le_total x y with hl | hr
  · exact clopen_cut hl hxy
  · obtain ⟨s, hs, hy, hx⟩ := clopen_cut hr (fun h ↦ hxy (connectedComponent_eq h ▸
      (mem_connectedComponent : y ∈ connectedComponent y)))
    exact ⟨sᶜ, hs.compl, hx, fun h ↦ h hy⟩

end TopologyByExample
