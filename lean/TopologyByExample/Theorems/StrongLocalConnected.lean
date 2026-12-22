/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.HomeomorphismGroupProperties
public import TopologyByExample.Theorems.LocalHomotopy
public import Mathlib.Topology.Connected.LocallyConnected
import TopologyByExample.Spaces.QuasicomponentPairs
import TopologyByExample.Theorems.PuncturedPlane

/-!
# Local connectedness from strong local homogeneity

A clopen subset of an open subspace is clopen in the whole space when it lies in
an ambiently closed set contained in the open subspace. Applying this to the difference between a
clopen set and its translate shows that a small supported move inside a component
cannot change its component in a prescribed open neighbourhood.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology

namespace TopologyByExample.StronglyLocallyHomogeneousSpace

variable {X : Type*} [TopologicalSpace X]

private theorem clopen_image {U K : Set X} (hu : IsOpen U) (hk : IsClosed K) (hku : K ⊆ U)
    {B : Set U} (hb : IsClopen B) (hbk : Subtype.val '' B ⊆ K) :
    IsClopen (Subtype.val '' B) := by
  refine ⟨?_, hu.isOpenMap_subtypeVal _ hb.isOpen⟩
  obtain ⟨F, hf, he⟩ := IsInducing.subtypeVal.image_eq_isClosed_inter_range hb.isClosed
  rw [Subtype.range_coe] at he
  have he' : Subtype.val '' B = F ∩ K := by
    rw [he] at hbk ⊢
    exact Subset.antisymm (subset_inter inter_subset_left hbk) (inter_subset_inter_right _ hku)
  rw [he']
  exact hf.inter hk

variable [RegularSpace X] [StronglyLocallyHomogeneousSpace X]

/-- The component inside an open neighbourhood is a relative neighbourhood in the
component of the whole space. -/
theorem component_mem_nhdsWithin {U : Set X} (hu : IsOpen U) {x : X} (hx : x ∈ U) :
    connectedComponentIn U x ∈ 𝓝[connectedComponent x] x := by
  have : StronglyLocallyHomogeneousSpace U := HomeoGroups.slh_open hu
  have : ConnectedQuasicomponents U := connectedQuasicomponents
  obtain ⟨K, hkx, hk, hku⟩ := exists_mem_nhds_isClosed_subset (hu.mem_nhds hx)
  let a : U := ⟨x, hx⟩
  obtain ⟨V, hv, hav, hvk, move⟩ := StronglyLocallyHomogeneousSpace.out a
    (Subtype.val ⁻¹' interior K) (isOpen_interior.preimage continuous_subtypeVal)
    (mem_interior_iff_mem_nhds.mpr hkx)
  rw [connectedComponentIn_eq_image hx]
  refine mem_nhdsWithin.mpr ⟨Subtype.val '' V, hu.isOpenMap_subtypeVal _ hv,
    ⟨a, hav, rfl⟩, ?_⟩
  rintro _ ⟨⟨b, hbv, rfl⟩, hbc⟩
  suffices hb : b ∈ connectedComponent a from ⟨b, hb, rfl⟩
  by_contra h
  obtain ⟨A, ha, hxa, hba⟩ := ConnectedQuasicomponents.out h
  obtain ⟨e, he, hfix⟩ := move a hav b hbv
  let B := A \ (e ⁻¹' A)
  have hB : IsClopen B := ha.diff (ha.preimage e.continuous)
  have hBK : Subtype.val '' B ⊆ K := by
    rintro _ ⟨z, hz, rfl⟩
    refine interior_subset (hvk ?_)
    by_contra hzv
    exact hz.2 (show e z ∈ A by rw [hfix z hzv]; exact hz.1)
  have hC := clopen_image hu hk hku hB hBK
  have hxB : x ∈ Subtype.val '' B := ⟨a, ⟨hxa, fun h ↦ hba (he ▸ (show e a ∈ A from h))⟩, rfl⟩
  obtain ⟨z, hz, hzb⟩ :=
    isPreconnected_connectedComponent.subset_isClopen hC ⟨x, mem_connectedComponent, hxB⟩ hbc
  exact hba ((Subtype.ext hzb : z = b) ▸ hz.1)

/-- A regular strongly locally homogeneous space with open components is locally connected. -/
theorem locallyConnected (ho : LocalHomotopy.OpenComponents X) : LocallyConnectedSpace X := by
  refine locallyConnectedSpace_iff_connected_subsets.mpr fun x U hu ↦
    ⟨connectedComponentIn (interior U) x, ?_, isPreconnected_connectedComponentIn,
      (connectedComponentIn_subset _ _).trans interior_subset⟩
  rw [← nhdsWithin_eq_nhds.mpr
    ((LocalHomotopy.components_iff.mp ho x).mem_nhds mem_connectedComponent)]
  exact component_mem_nhdsWithin isOpen_interior (mem_interior_iff_mem_nhds.mpr hu)

end TopologyByExample.StronglyLocallyHomogeneousSpace
