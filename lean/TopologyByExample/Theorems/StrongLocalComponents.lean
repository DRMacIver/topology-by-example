/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.StrongLocalSeparation
public import Mathlib.Topology.Connected.LocallyConnected
public import Mathlib.Topology.ExtremallyDisconnected

/-!
# Homogeneous sums of hyperconnected components

A single clopen hyperconnected component suffices in a homogeneous space. Local
connectedness and extremal disconnectedness then follow from the same description.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Topology

namespace TopologyByExample.StrongLocalComponents

variable {X : Type*} [TopologicalSpace X] [R0Space X]
  [StronglyLocallyHomogeneousSpace X] [HomogeneousSpace X]

/-- In the non-R₁ case every component is open and hyperconnected. -/
theorem components (h : ¬R1Space X) (x : X) :
    IsOpen (connectedComponent x) ∧ IsPreirreducible (connectedComponent x) := by
  obtain ⟨a, hc, hi⟩ := StrongLocalSeparation.exists_component h
  obtain ⟨e, rfl⟩ := HomogeneousSpace.out a x
  have he : e '' connectedComponent a = connectedComponent (e a) := by
    refine Subset.antisymm (e.continuous.image_connectedComponent_subset a) fun y hy ↦ ?_
    have hh := e.symm.continuous.image_connectedComponent_subset (e a) (mem_image_of_mem _ hy)
    rw [e.symm_apply_apply] at hh
    exact ⟨_, hh, e.apply_symm_apply y⟩
  rw [← he]
  exact ⟨e.isOpenMap _ hc.isOpen, hi.image e e.continuous.continuousOn⟩

/-- Intersect the component with a prescribed open neighbourhood. -/
theorem locallyConnected (h : ¬R1Space X) : LocallyConnectedSpace X := by
  apply locallyConnectedSpace_iff_subsets_isOpen_isConnected.mpr
  intro x U hU
  obtain ⟨V, hv, ho, hx⟩ := mem_nhds_iff.mp hU
  obtain ⟨hc, hi⟩ := components h x
  have hne : x ∈ connectedComponent x ∩ V := ⟨mem_connectedComponent, hx⟩
  have h' := hi.subset_irreducible ⟨x, hne⟩ (hc.inter ho) (Subset.refl _) inter_subset_left
  exact ⟨_, inter_subset_right.trans hv, hc.inter ho, hne, h'.1, h'.2.isPreconnected⟩

/-- The closure of an open set contains every component it meets. -/
theorem extremallyDisconnected (h : ¬R1Space X) : ExtremallyDisconnected X := by
  constructor
  intro U hu
  apply isOpen_iff_mem_nhds.mpr
  intro x hx
  obtain ⟨hc, hi⟩ := components h x
  have hm := mem_closure_iff.mp hx _ hc mem_connectedComponent
  exact Filter.mem_of_superset (hc.mem_nhds mem_connectedComponent)
    ((subset_closure_inter_of_isPreirreducible_of_isOpen hi hu hm).trans
      (closure_mono inter_subset_right))

end TopologyByExample.StrongLocalComponents
