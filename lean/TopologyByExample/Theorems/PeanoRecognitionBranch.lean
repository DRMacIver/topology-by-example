/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PeanoRecognition
public import TopologyByExample.Theorems.PeanoRecognitionDispersion
import all TopologyByExample.Theorems.PeanoRecognitionDispersion
import TopologyByExample.Theorems.Category
import TopologyByExample.Theorems.SparseTwin004
import TopologyByExample.Theorems.SparseTwin007

/-!
# Homogeneous continua and local cuts

A local cut point gives local real coordinates by the countable arc cover and
Baire category argument. In a homogeneous Peano continuum this recognises the
circle. A countable separator of a connected open set would give a local cut
point by isolating a point of the common boundary of the two sides.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample.PolishSpaces

variable {X : Type*} [TopologicalSpace X]

/-- In a second-countable homogeneous locally path connected Hausdorff Baire space
without isolated points, one local cut point supplies real coordinates everywhere. -/
theorem charts_of_homogeneous_local_cut [T2Space X] [PerfectSpace X] [BaireSpace X]
    [SecondCountableTopology X] [LocallyPathConnectedSpace X] [HomogeneousSpace X]
    {U : Set X} {x : X} (ho : IsOpen U) (hc : IsPreconnected U) (hx : x ∈ U)
    (hcut : ¬IsPreconnected (U \ {x})) : LocalModels.Charts X ℝ := by
  have : Nonempty X := ⟨x⟩
  have hall (y : X) : ∃ W : Set X, IsOpen W ∧ IsPreconnected W ∧ y ∈ W ∧
      ¬IsPreconnected (W \ {y}) := by
    obtain ⟨e, rfl⟩ := HomogeneousSpace.out x y
    refine ⟨e '' U, e.isOpenMap _ ho, hc.image _ e.continuous.continuousOn,
      mem_image_of_mem _ hx, fun hpre ↦ hcut ?_⟩
    rw [← image_singleton, ← Set.image_sdiff e.injective] at hpre
    exact (Homeomorph.isPreconnected_image e).mp hpre
  obtain ⟨f, hf, hi, hu⟩ := arc_with_interior hall
  obtain ⟨w, hw⟩ := chart_of_arc hf hi hu
  constructor
  intro z
  obtain ⟨e, rfl⟩ := HomogeneousSpace.out w z
  exact hw.map e

/-- A local cut point recognises the circle among homogeneous Peano continua. -/
theorem circle_of_homogeneous_local_cut [CompactSpace X] [PreconnectedSpace X]
    [LocallyConnectedSpace X] [MetrizableSpace X] [Nontrivial X] [HomogeneousSpace X]
    {U : Set X} {x : X} (ho : IsOpen U) (hc : IsPreconnected U) (hx : x ∈ U)
    (hcut : ¬IsPreconnected (U \ {x})) : Nonempty (X ≃ₜ Circle) := by
  let := TopologicalSpace.metrizableSpaceMetric X
  have : ConnectedSpace X := ⟨inferInstance⟩
  have : LocallyPathConnectedSpace X :=
    locallyPathConnectedSpace_of_completelyMetrizable_locallyConnected
  exact Characterisations.compact_connected_oneManifold
    (charts_of_homogeneous_local_cut ho hc hx hcut) (not_isEmpty_of_nonempty X)

/-- The corresponding noncompact connected case gives the real line. -/
theorem line_of_homogeneous_local_cut [IsCompletelyMetrizableSpace X] [PreconnectedSpace X]
    [SeparableSpace X] [LocallyConnectedSpace X] [HomogeneousSpace X]
    (hnc : ¬CompactSpace X) {U : Set X} {x : X} (ho : IsOpen U) (hc : IsPreconnected U)
    (hx : x ∈ U) (hcut : ¬IsPreconnected (U \ {x})) : Nonempty (X ≃ₜ ℝ) := by
  let := upgradeIsCompletelyMetrizable X
  have : SecondCountableTopology X := UniformSpace.secondCountable_of_separable X
  have : Nontrivial X := not_subsingleton_iff_nontrivial.mp fun _ ↦
    hnc (@Finite.compactSpace X _ Finite.of_subsingleton)
  have : ConnectedSpace X := ⟨inferInstance⟩
  have : LocallyPathConnectedSpace X :=
    locallyPathConnectedSpace_of_completelyMetrizable_locallyConnected
  exact Characterisations.noncompact_connected_oneManifold hnc
    (charts_of_homogeneous_local_cut ho hc hx hcut)

private theorem isolate_boundary [IsCompletelyMetrizableSpace X] {B : Set X}
    (hb : IsGδ B) (hc : B.Countable) (hne : B.Nonempty) :
    ∃ x ∈ B, ∃ W : Set X, IsOpen W ∧ x ∈ W ∧ W ∩ B ⊆ {x} := by
  have := hc.to_subtype
  have := hne.to_subtype
  have := hb.isCompletelyMetrizableSpace
  have h : HasIsolatedPoint B :=
    hasIsolatedPoint_of_countable_of_not_isMeagre_univ not_isMeagre_univ_of_baireSpace
  obtain ⟨x, hx⟩ := h.exists_isOpen_singleton
  obtain ⟨W, ho, he⟩ := isOpen_induced_iff.mp hx
  refine ⟨x, x.property, W, ho, ?_, ?_⟩
  · exact show x ∈ Subtype.val ⁻¹' W from he.symm ▸ mem_singleton x
  · rintro y ⟨hy, hyB⟩
    have hz : (⟨y, hyB⟩ : B) ∈ Subtype.val ⁻¹' W := hy
    rw [he] at hz
    exact congrArg Subtype.val (mem_singleton_iff.mp hz)

/-- A countable separator of a connected open set contains a local cut point. -/
theorem local_cut_of_countable_separator [IsCompletelyMetrizableSpace X]
    [LocallyConnectedSpace X] [PerfectSpace X] {U D : Set X}
    (ho : IsOpen U) (hc : IsPreconnected U) (hd : D.Countable)
    (hn : ¬IsPreconnected (U \ D)) :
    ∃ V ⊆ U, ∃ x ∈ D, IsOpen V ∧ IsPreconnected V ∧ x ∈ V ∧ ¬IsPreconnected (V \ {x}) := by
  let E := U \ D
  have he : U ⊆ closure E :=
    (dense_compl_of_countable_of_baireSpace hd).open_subset_closure_inter ho
  simp only [isPreconnected_closed_iff, not_forall] at hn
  obtain ⟨A, C, ha, hC, hac, hpa, hpc, hdis⟩ := hn
  let P := E ∩ A
  let Q := E ∩ C
  have hcov : U ⊆ closure P ∪ closure Q := by
    rw [← closure_union]
    exact he.trans (closure_mono fun _ hx ↦ (hac hx).imp (fun h ↦ ⟨hx, h⟩) (fun h ↦ ⟨hx, h⟩))
  let B := U ∩ (closure P ∩ closure Q)
  have hne : B.Nonempty := by
    apply isPreconnected_closed_iff.mp hc _ _ isClosed_closure isClosed_closure hcov
    · obtain ⟨a, he', ha'⟩ := hpa
      exact ⟨a, he'.1, subset_closure ⟨he', ha'⟩⟩
    · obtain ⟨c, he', hc'⟩ := hpc
      exact ⟨c, he'.1, subset_closure ⟨he', hc'⟩⟩
  have hb : IsGδ B := ho.isGδ.inter (isClosed_closure.inter isClosed_closure).isGδ
  have hsubD : B ⊆ D := by
    refine fun x hx ↦ by_contra fun h ↦ hdis ⟨x, ⟨hx.1, h⟩, ?_, ?_⟩
    · exact closure_minimal (show P ⊆ A from inter_subset_right) ha hx.2.1
    · exact closure_minimal (show Q ⊆ C from inter_subset_right) hC hx.2.2
  obtain ⟨x, hx, W, hw, hxw, hwB⟩ := isolate_boundary hb (hd.mono hsubD) hne
  obtain ⟨V, hv, hv', hxv, hconn⟩ :=
    locallyConnectedSpace_iff_subsets_isOpen_isConnected.mp ‹LocallyConnectedSpace X› x
      (W ∩ U) ((hw.inter ho).mem_nhds ⟨hxw, hx.1⟩)
  refine ⟨V, hv.trans inter_subset_right, x, hsubD hx, hv', hconn.isPreconnected, hxv,
    fun h ↦ ?_⟩
  have hmeet {R : Set X} (hr : R ⊆ E) (hxr : x ∈ closure R) :
      ((V \ {x}) ∩ closure R).Nonempty := by
    obtain ⟨y, hyv, hyr⟩ := mem_closure_iff.mp hxr V hv' hxv
    refine ⟨y, ⟨hyv, ?_⟩, subset_closure hyr⟩
    rintro rfl
    exact (hr hyr).2 (hsubD hx)
  obtain ⟨y, hy, hp', hq'⟩ := isPreconnected_closed_iff.mp h _ _
    isClosed_closure isClosed_closure (fun y hy ↦ hcov (hv hy.1).2)
    (hmeet (show P ⊆ E from inter_subset_left) hx.2.1)
    (hmeet (show Q ⊆ E from inter_subset_left) hx.2.2)
  exact hy.2 (hwB ⟨(hv hy.1).1, (hv hy.1).2, hp', hq'⟩)

/-- Except on the circle, no countable set separates any connected open set
in a nondegenerate homogeneous Peano continuum. -/
theorem open_countable_deletion_of_not_circle [CompactSpace X] [PreconnectedSpace X]
    [LocallyConnectedSpace X] [MetrizableSpace X] [Nontrivial X] [HomogeneousSpace X]
    (hn : ¬Nonempty (X ≃ₜ Circle)) {U D : Set X}
    (ho : IsOpen U) (hc : IsPreconnected U) (hd : D.Countable) :
    IsPreconnected (U \ D) := by
  let := TopologicalSpace.metrizableSpaceMetric X
  have : ConnectedSpace X := ⟨inferInstance⟩
  by_contra h
  obtain ⟨V, _, x, _, hv, hv', hx, hcut⟩ := local_cut_of_countable_separator ho hc hd h
  exact hn (circle_of_homogeneous_local_cut hv hv' hx hcut)

/-- Countable deletion preserves local path connectedness in every open set
of a homogeneous Peano continuum other than a circle. -/
theorem locally_path_connected_deletion_of_not_circle [CompactSpace X] [PreconnectedSpace X]
    [LocallyConnectedSpace X] [MetrizableSpace X] [Nontrivial X] [HomogeneousSpace X]
    (hn : ¬Nonempty (X ≃ₜ Circle)) {U D : Set X} (ho : IsOpen U) (hd : D.Countable) :
    LocallyPathConnectedSpace (U \ D : Set X) := by
  let := TopologicalSpace.metrizableSpaceMetric X
  have : IsCompletelyMetrizableSpace (U \ D : Set X) :=
    (ho.isGδ.inter hd.isGδ_compl).isCompletelyMetrizableSpace
  have : LocallyConnectedSpace (U \ D : Set X) := by
    refine locallyConnectedSpace_of_connected_bases (fun _ s ↦ Subtype.val ⁻¹' s)
      (fun x s ↦ (IsOpen s ∧ x.val ∈ s ∧ IsConnected s) ∧ s ⊆ U) (fun x ↦ ?_) ?_
    · rw [IsInducing.subtypeVal.nhds_eq_comap]
      exact LocallyConnectedSpace.open_connected_basis x.val |>.restrict_subset
        (ho.mem_nhds x.property.1) |>.comap _
    · rintro x s ⟨⟨hs, _, hc⟩, hsub⟩
      apply IsInducing.subtypeVal.isPreconnected_image.mp
      rw [Subtype.image_preimage_coe, show (U \ D) ∩ s = s \ D by
        ext y; exact ⟨fun h ↦ ⟨h.2, h.1.2⟩, fun h ↦ ⟨⟨hsub h.1, h.2⟩, h.1⟩⟩]
      exact open_countable_deletion_of_not_circle hn hs hc.isPreconnected hd
  exact locallyPathConnectedSpace_of_completelyMetrizable_locallyConnected

/-- Any two surviving points of a connected open set are joined by a path
missing the prescribed countable set. -/
theorem path_connected_deletion_of_not_circle [CompactSpace X] [PreconnectedSpace X]
    [LocallyConnectedSpace X] [MetrizableSpace X] [Nontrivial X] [HomogeneousSpace X]
    (hn : ¬Nonempty (X ≃ₜ Circle)) {U D : Set X}
    (ho : IsOpen U) (hc : IsConnected U) (hd : D.Countable) : IsPathConnected (U \ D) := by
  let := TopologicalSpace.metrizableSpaceMetric X
  have : ConnectedSpace X := ⟨inferInstance⟩
  obtain ⟨x, hx, hxu⟩ := (dense_compl_of_countable_of_baireSpace hd).exists_mem_open ho hc.nonempty
  have := isPreconnected_iff_preconnectedSpace.mp
    (open_countable_deletion_of_not_circle hn ho hc.isPreconnected hd)
  have : ConnectedSpace (U \ D : Set X) := ⟨⟨⟨x, hxu, hx⟩⟩⟩
  have := locally_path_connected_deletion_of_not_circle hn ho hd
  exact isPathConnected_iff_pathConnectedSpace.mpr PathConnectedSpace.of_locallyPathConnectedSpace

/-- Outside the circle case, every nonempty open set contains an embedded circle
avoiding any prescribed countable set. -/
theorem circle_avoiding_countable_of_not_circle [CompactSpace X] [PreconnectedSpace X]
    [LocallyConnectedSpace X] [MetrizableSpace X] [Nontrivial X] [HomogeneousSpace X]
    (hn : ¬Nonempty (X ≃ₜ Circle)) {U D : Set X}
    (ho : IsOpen U) (hu : U.Nonempty) (hd : D.Countable) :
    ∃ e : C(Circle, X), Function.Injective e ∧ range e ⊆ U \ D := by
  let := TopologicalSpace.metrizableSpaceMetric X
  have : ConnectedSpace X := ⟨inferInstance⟩
  obtain ⟨z, hz⟩ := hu
  obtain ⟨V, hsub, hv, _, hc⟩ :=
    locallyConnectedSpace_iff_subsets_isOpen_isConnected.mp ‹LocallyConnectedSpace X› z U
      (ho.mem_nhds hz)
  have := isPreconnected_iff_preconnectedSpace.mp
    (open_countable_deletion_of_not_circle hn hv hc.isPreconnected hd)
  have := locally_path_connected_deletion_of_not_circle hn hv hd
  have : Nontrivial (V \ D : Set X) := by
    obtain ⟨x, hx, hxv⟩ :=
      (dense_compl_of_countable_of_baireSpace hd).exists_mem_open hv hc.nonempty
    obtain ⟨y, hy, hyv⟩ :=
      (dense_compl_of_countable_of_baireSpace (hd.insert x)).exists_mem_open hv hc.nonempty
    exact ⟨⟨⟨y, hyv, fun h ↦ hy (.inr h)⟩, ⟨x, hxv, hx⟩,
      fun h ↦ hy (.inl (congrArg Subtype.val h))⟩⟩
  have hcut : ¬HasCutPoint (V \ D : Set X) := by
    intro h
    obtain ⟨p, hp⟩ := h.exists_point
    apply hp
    apply IsInducing.subtypeVal.isPreconnected_image.mp
    rw [show ({p} : Set (V \ D : Set X))ᶜ = univ \ {p} by ext; simp,
      image_sdiff Subtype.val_injective, image_univ, Subtype.range_coe, image_singleton,
      sdiff_sdiff_left]
    exact open_countable_deletion_of_not_circle hn hv hc.isPreconnected
      (hd.union (countable_singleton p.val))
  obtain ⟨e, he⟩ := contains_circle_of_no_cutPoint hcut
  refine ⟨⟨fun t ↦ (e t).val, continuous_subtypeVal.comp e.continuous⟩,
    Subtype.val_injective.comp he, range_subset_iff.mpr fun t ↦ ?_⟩
  exact ⟨hsub (e t).property.1, (e t).property.2⟩

end TopologyByExample.PolishSpaces
