/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Operators.Sum
public import TopologyByExample.Theorems.LocalHomotopy
import all TopologyByExample.Theorems.LocalHomotopy
public import TopologyByExample.Theorems.GridProperties

/-!
# Open path components

A space has open path components (here: every point has a path connected neighbourhood) if and
only if both summands of its disjoint sum do. A totally path disconnected space with this property
is discrete, since a path connected set in a totally path disconnected space is a subsingleton.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Filter Topology

namespace TopologyByExample.SatX2

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- A path connected subset of a sum containing a point of the left summand lies in it. -/
theorem subset_range_inl_of_isPathConnected {s : Set (X ⊕ Y)} (hs : IsPathConnected s) {a : X}
    (ha : Sum.inl a ∈ s) : s ⊆ range (Sum.inl : X → X ⊕ Y) :=
  hs.isConnected.isPreconnected.subset_left_of_subset_union isOpen_range_inl isOpen_range_inr
    isCompl_range_inl_range_inr.disjoint
    (by rw [isCompl_range_inl_range_inr.sup_eq_top]; exact subset_univ _) ⟨_, ha, ⟨a, rfl⟩⟩

/-- A path connected subset of a sum containing a point of the right summand lies in it. -/
theorem subset_range_inr_of_isPathConnected {s : Set (X ⊕ Y)} (hs : IsPathConnected s) {b : Y}
    (hb : Sum.inr b ∈ s) : s ⊆ range (Sum.inr : Y → X ⊕ Y) :=
  hs.isConnected.isPreconnected.subset_left_of_subset_union isOpen_range_inr isOpen_range_inl
    isCompl_range_inl_range_inr.disjoint.symm
    (by rw [sup_comm, isCompl_range_inl_range_inr.sup_eq_top]; exact subset_univ _)
    ⟨_, hb, ⟨b, rfl⟩⟩

/-- A disjoint sum has open path components iff both summands do. -/
theorem openPathComponents_sum_iff :
    LocalHomotopy.OpenPathComponents (X ⊕ Y) ↔
      LocalHomotopy.OpenPathComponents X ∧ LocalHomotopy.OpenPathComponents Y := by
  unfold LocalHomotopy.OpenPathComponents LocalHomotopy.Around
  constructor
  · intro h
    refine ⟨fun a ↦ ?_, fun b ↦ ?_⟩
    · obtain ⟨s, hs, hp⟩ := h (Sum.inl a)
      have hsub := subset_range_inl_of_isPathConnected hp (mem_of_mem_nhds hs)
      refine ⟨Sum.inl ⁻¹' s, continuous_inl.continuousAt.preimage_mem_nhds hs, ?_⟩
      rw [(IsEmbedding.inl (X := X) (Y := Y)).isInducing.isPathConnected_iff,
        image_preimage_eq_of_subset hsub]
      exact hp
    · obtain ⟨s, hs, hp⟩ := h (Sum.inr b)
      have hsub := subset_range_inr_of_isPathConnected hp (mem_of_mem_nhds hs)
      refine ⟨Sum.inr ⁻¹' s, continuous_inr.continuousAt.preimage_mem_nhds hs, ?_⟩
      rw [(IsEmbedding.inr (X := X) (Y := Y)).isInducing.isPathConnected_iff,
        image_preimage_eq_of_subset hsub]
      exact hp
  · rintro ⟨hX, hY⟩ (a | b)
    · obtain ⟨s, hs, hp⟩ := hX a
      exact ⟨Sum.inl '' s, IsOpenEmbedding.inl.isOpenMap.image_mem_nhds hs,
        hp.image continuous_inl⟩
    · obtain ⟨s, hs, hp⟩ := hY b
      exact ⟨Sum.inr '' s, IsOpenEmbedding.inr.isOpenMap.image_mem_nhds hs,
        hp.image continuous_inr⟩

/-- A path connected subset of a totally path disconnected space is a subsingleton. -/
theorem subsingleton_of_isPathConnected [TotallyPathDisconnectedSpace X] {s : Set X}
    (hs : IsPathConnected s) : s.Subsingleton := by
  intro x hx y hy
  obtain ⟨z, _, hzs⟩ := hs
  have h1 := TotallyPathDisconnectedSpace.eq_of_joined z x (hzs hx).joined
  have h2 := TotallyPathDisconnectedSpace.eq_of_joined z y (hzs hy).joined
  exact h1.symm.trans h2

/-- A totally path disconnected space in which every point has a path connected neighbourhood is
discrete. -/
theorem discreteTopology_of_openPathComponents [TotallyPathDisconnectedSpace X]
    (h : LocalHomotopy.OpenPathComponents X) : DiscreteTopology X := by
  refine discreteTopology_iff_isOpen_singleton.mpr fun x ↦ ?_
  unfold LocalHomotopy.OpenPathComponents LocalHomotopy.Around at h
  obtain ⟨s, hs, hp⟩ := h x
  have hsub := subsingleton_of_isPathConnected hp
  have : s = {x} := hsub.eq_singleton_of_mem (mem_of_mem_nhds hs)
  rw [← this]
  exact isOpen_iff_mem_nhds.mpr fun y hy ↦ by
    have : y = x := hsub hy (mem_of_mem_nhds hs)
    subst this
    exact hs

end TopologyByExample.SatX2
