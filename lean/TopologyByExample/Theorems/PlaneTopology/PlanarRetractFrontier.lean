/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PlaneTopology.PlanarRetractCore
public import TopologyByExample.Theorems.PlaneTopology.PlanarRetractHoles
import TopologyByExample.Spaces.Circle

/-!
# Contractibility of planar continua and their boundaries

A locally connected planar continuum is contractible exactly when it
does not separate the plane. If it does not separate the plane, its
boundary is locally path connected, and the existence of interior points
is precisely the obstruction to contractibility or simple connectivity
of the boundary.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Metric Set Topology

namespace TopologyByExample

/-- A Hausdorff continuous image of a compact locally path connected
subspace is locally path connected. -/
theorem locallyPathConnectedSpace_image_of_isCompact
    {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y] [T2Space Y]
    {S : Set X} [LocallyPathConnectedSpace S] {f : X → Y}
    (hs : IsCompact S) (hf : ContinuousOn f S) : LocallyPathConnectedSpace (f '' S) := by
  have := isCompact_iff_compactSpace.mp hs
  let g : S → f '' S := fun x ↦ ⟨f x, mem_image_of_mem _ x.property⟩
  have hg : Continuous g := hf.domRestrict.subtype_mk _
  have ho : Function.Surjective g := by
    rintro ⟨_, x, hx, rfl⟩
    exact ⟨⟨x, hx⟩, rfl⟩
  exact (IsQuotientMap.of_surjective_continuous ho hg).locallyPathConnectedSpace

variable {K : Set ℂ}

/-- A locally connected planar continuum is contractible if and only if
its complement is connected. -/
theorem contractibleSpace_iff_isPreconnected_compl
    (hk : IsCompact K) (hc : IsConnected K) [LocallyConnectedSpace K] :
    ContractibleSpace K ↔ IsPreconnected Kᶜ :=
  ⟨fun _ ↦ (isConnected_compl_of_contractibleSpace hk).isPreconnected,
    fun hu ↦ contractibleSpace_of_isPreconnected_compl hk hc hu⟩

/-- Simple connectivity implies contractibility for compact locally
path connected subsets of the plane. -/
theorem contractibleSpace_of_simplyConnectedSpace (hk : IsCompact K)
    [SimplyConnectedSpace K] [LocallyPathConnectedSpace K] : ContractibleSpace K :=
  contractibleSpace_of_isPreconnected_compl hk
    (isConnected_iff_connectedSpace.mpr inferInstance)
    (isConnected_compl_of_simplyConnectedSpace hk).isPreconnected

/-- The boundary of a compact, locally connected, preconnected subset of
the plane with connected complement is locally path connected. -/
theorem locallyPathConnectedSpace_frontier_of_isPreconnected_compl
    (hk : IsCompact K) (hc : IsPreconnected K) (hu : IsPreconnected Kᶜ)
    [LocallyConnectedSpace K] : LocallyPathConnectedSpace (frontier K) := by
  rcases K.subsingleton_or_nontrivial with hs | hn
  · have : Subsingleton (frontier K) := (hs.anti hk.isClosed.frontier_subset).coe_sort
    infer_instance
  obtain ⟨F, hf, -, -, -, hm⟩ := exists_continuous_exterior_uniformization hk hc hu hn
  have : LocallyPathConnectedSpace (sphere (0 : ℂ) 1) := Circle.locallyPathConnectedSpace
  have hs : sphere (0 : ℂ) 1 ⊆ {z | 1 ≤ ‖z‖} := fun _ hz ↦ (mem_sphere_zero_iff_norm.mp hz).ge
  rw [← hm]
  exact locallyPathConnectedSpace_image_of_isCompact (isCompact_sphere _ _) (hf.mono hs)

/-- A locally connected full planar continuum has contractible boundary
exactly when it has empty interior. -/
theorem contractibleSpace_frontier_iff_interior_eq_empty
    (hk : IsCompact K) (hc : IsConnected K) (hu : IsPreconnected Kᶜ)
    [LocallyConnectedSpace K] : ContractibleSpace (frontier K) ↔ interior K = ∅ := by
  constructor
  · intro h
    exact not_nonempty_iff_eq_empty.mp fun hi ↦
      not_contractibleSpace_frontier_of_nonempty_interior hk.isBounded hi h
  · intro hi
    rw [frontier, hk.isClosed.closure_eq, hi, sdiff_empty]
    exact contractibleSpace_of_isPreconnected_compl hk hc hu

/-- A locally connected full planar continuum has simply connected
boundary exactly when it has empty interior. -/
theorem simplyConnectedSpace_frontier_iff_interior_eq_empty
    (hk : IsCompact K) (hc : IsConnected K) (hu : IsPreconnected Kᶜ)
    [LocallyConnectedSpace K] : SimplyConnectedSpace (frontier K) ↔ interior K = ∅ := by
  have := locallyPathConnectedSpace_frontier_of_isPreconnected_compl hk hc.isPreconnected hu
  rw [← contractibleSpace_frontier_iff_interior_eq_empty hk hc hu]
  exact ⟨fun _ ↦ contractibleSpace_of_simplyConnectedSpace
      (hk.of_isClosed_subset isClosed_frontier hk.isClosed.frontier_subset),
    fun _ ↦ inferInstance⟩

end TopologyByExample
