/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CountableDispersionSet
public import TopologyByExample.Theorems.PolishSpacesProperties
public import TopologyByExample.Theorems.LocalHomotopy

/-!
# Dispersion sets in homogeneous spaces

If one component is nontrivial then all are. The components meeting
a countable dispersion set therefore cover the space. Second category
gives a component with interior, which translates to every point.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample.DispersionNetwork

variable {X : Type*} [TopologicalSpace X] [HomogeneousSpace X]


/-- A nonempty open set in a homogeneous space with nontrivial components need not
contain such a component. A nonempty clopen set always does. -/
theorem clopen_nontrivial (ht : ¬ TotallyDisconnectedSpace X) {V : Set X}
    (hv : IsClopen V) (hn : V.Nonempty) : ¬ IsTotallyDisconnected V := by
  obtain ⟨x, hx⟩ := hn
  intro hd
  apply ht
  refine ⟨fun K _ hk a ha b hb ↦ ?_⟩
  obtain ⟨f, hf⟩ := HomogeneousSpace.out a x
  have hc := hk.image f f.continuous.continuousOn
  have hV : f '' K ⊆ V := hc.subset_isClopen hv ⟨x, ⟨a, ha, hf⟩, hx⟩
  exact f.injective (hd _ hV hc (mem_image_of_mem _ ha) (mem_image_of_mem _ hb))

/-- All components meet the given dispersion set. -/
theorem cover (ht : ¬ TotallyDisconnectedSpace X) {D : Set X}
    (hd : IsTotallyDisconnected Dᶜ) :
    (⋃ d : D, connectedComponent d.val) = univ := by
  apply eq_univ_of_forall
  intro x
  by_contra hn
  have hs : connectedComponent x ⊆ Dᶜ := by
    intro y hy hyd
    exact hn (mem_iUnion.mpr ⟨⟨y, hyd⟩, (connectedComponent_eq hy) ▸ mem_connectedComponent⟩)
  apply ht
  refine ⟨fun K _ hk a ha b hb ↦ ?_⟩
  obtain ⟨f, hf⟩ := HomogeneousSpace.out a x
  have hc := hk.image f f.continuous.continuousOn
  have hh := hc.subset_connectedComponent (show x ∈ f '' K from ⟨a, ha, hf⟩)
  exact f.injective (hd _ (hh.trans hs) hc (mem_image_of_mem _ ha) (mem_image_of_mem _ hb))

/-- In second category, some component has interior. -/
theorem openComponents [HasCountableDispersionSet X] (hm : ¬ IsMeagre (univ : Set X))
    (ht : ¬ TotallyDisconnectedSpace X) : LocalHomotopy.OpenComponents X := by
  obtain ⟨D, hc, hd⟩ := HasCountableDispersionSet.exists_set (X := X)
  have : Countable D := hc
  by_contra hn
  apply hm
  rw [← cover ht hd]
  apply isMeagre_iUnion
  intro d
  apply IsNowhereDense.isMeagre
  rw [IsNowhereDense, isClosed_connectedComponent.closure_eq]
  apply eq_empty_of_forall_notMem
  intro z hz
  apply hn
  apply LocalHomotopy.components_iff.mpr
  intro x
  refine isOpen_iff_mem_nhds.mpr fun y hy ↦ ?_
  obtain ⟨f, hf⟩ := HomogeneousSpace.out z y
  rw [connectedComponent_eq hy, ← hf]
  exact Filter.mem_of_superset (f.isOpenMap.image_mem_nhds (mem_interior_iff_mem_nhds.mp hz))
    ((isPreconnected_connectedComponent.image f f.continuous.continuousOn).subset_connectedComponent
      (mem_image_of_mem f (interior_subset hz)))

end TopologyByExample.DispersionNetwork
