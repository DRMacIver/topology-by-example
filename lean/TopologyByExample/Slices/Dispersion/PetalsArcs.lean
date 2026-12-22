/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Slices.Dispersion.Petals
public import TopologyByExample.Theorems.ArcConnectedness
import TopologyByExample.Theorems.PathToArc
import Mathlib.Tactic.TypeStar

/-!
# Arcs in a countable bouquet

A common path-connected neighbourhood in the petals gives a path-connected
neighbourhood of the root. Loop erasure in the Hausdorff setting yields arcs.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Topology

namespace TopologyByExample.PilotPetals

variable {X : Type*} [TopologicalSpace X] {o : X}

/-- Each point of a uniform neighbourhood can be joined to its root. -/
theorem uniform_paths {V : Set X} (ho : o ∈ V) (hv : IsPathConnected V) :
    IsPathConnected (coord (o := o) ⁻¹' V) := by
  refine ⟨root o, ho, ?_⟩
  intro z hz
  obtain ⟨i, x, rfl⟩ := cover z
  have h := (hv.joinedIn o ho x hz).map (continuous_petal o i).continuousOn
  rw [petal_root] at h
  refine h.mono ?_
  rintro _ ⟨y, hy, rfl⟩
  exact hy

/-- Paths on the individual petals connect all points via the root. -/
theorem pathConnectedSpace (o : X) [PathConnectedSpace X] : PathConnectedSpace (Space o) := by
  have h := uniform_paths (mem_univ o) isPathConnected_univ
  rwa [preimage_univ, pathConnectedSpace_iff_univ.symm] at h

variable [T2Space X]

/-- Erasing loops in paths gives embedded arcs. -/
theorem arcConnectedSpace (o : X) [PathConnectedSpace X] : ArcConnectedSpace (Space o) := by
  have := pathConnectedSpace o
  have := injectivelyPathConnectedSpace_of_t2_pathPreconnected (X := Space o)
  infer_instance

/-- At the root take a common arc-connected neighbourhood on all petals.
Away from the root use the open punctured part of the given petal. -/
theorem locallyArcConnectedSpace (o : X) (h : LocallyArcConnectedSpace X) :
    LocallyArcConnectedSpace (Space o) := by
  refine ⟨fun z U hu hz ↦ ?_⟩
  by_cases e : z = root o
  · subst z
    obtain ⟨W, hw, ho, hwu⟩ := uniform_open hu hz
    obtain ⟨V, hv, hx, hvw, ha⟩ := h.exists_open o W hw ho
    refine ⟨_, hv.preimage continuous_coord, hx, (preimage_mono hvw).trans hwu, ?_⟩
    have : Nonempty V := ⟨⟨o, hx⟩⟩
    have hp : IsPathConnected V :=
      isPathConnected_iff_pathConnectedSpace.mpr PathPreconnectedSpace.pathConnectedSpace
    have := isPathConnected_iff_pathConnectedSpace.mp (uniform_paths hx hp)
    have := injectivelyPathConnectedSpace_of_t2_pathPreconnected (X := ↥(coord (o := o) ⁻¹' V))
    infer_instance
  obtain ⟨i, x, rfl⟩ := cover z
  have hn : x ≠ o := fun h ↦ e (h.symm ▸ petal_root o i)
  obtain ⟨V, hv, hx, hs, ha⟩ := h.exists_open x _
    ((hu.preimage (continuous_petal o i)).inter isOpen_compl_singleton) ⟨hz, hn⟩
  exact ⟨_, open_image i hv (fun h ↦ (hs h).2 rfl), mem_image_of_mem _ hx,
    image_subset_iff.mpr (fun y hy ↦ (hs hy).1),
    (TopologyByExample.Homeomorph.arcConnectedSpace_iff
      ((embedding_petal o i).homeomorphImage V)).mp ha⟩

end TopologyByExample.PilotPetals
