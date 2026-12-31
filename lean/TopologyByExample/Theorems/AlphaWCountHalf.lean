/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaWCountDense
public import TopologyByExample.Theorems.AlphaWRegularCovers
public import TopologyByExample.Theorems.THalfClosedPoints

/-!
# Countable bases at closed points of W-spaces

In a T₁⁄₂ space every singleton is either open or closed. In the second
case it suffices to separate the point from disjoint closed sets.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.WSpace

variable {X : Type*} [TopologicalSpace X] [WSpace X] [LocallySeparableSpace X]

private theorem first_half (h : THalfSpace X)
    (hs : ∀ x : X, IsClosed ({x} : Set X) → ∀ F : Set X, IsClosed F →
      Disjoint {x} F → SeparatedNhds {x} F) : FirstCountableTopology X := by
  constructor
  intro x
  rcases h x with hx | hx
  · rw [(isOpen_singleton_iff_nhds_eq_pure x).mp hx]
    infer_instance
  apply countable_at
  intro W hw
  obtain ⟨U, V, hu, hv, hxu, hvw, hd⟩ := hs x hx _ isOpen_interior.isClosed_compl
    (disjoint_compl_right.mono_left
      (singleton_subset_iff.mpr (mem_interior_iff_mem_nhds.mpr hw)))
  exact ⟨U, hu.mem_nhds (hxu rfl), fun y hy ↦ interior_subset
    (by_contra fun hn ↦ disjoint_left.mp (hd.closure_left hv) (interior_subset hy) (hvw hn))⟩

/-- Pseudonormality separates each closed singleton. -/
theorem first_pseudo [PseudonormalSpace X] (h : THalfSpace X) : FirstCountableTopology X :=
  first_half h fun x hx _ hf hd ↦ PseudonormalSpace.out (countable_singleton x) hx hf hd

/-- In the collectionwise Hausdorff case, use the W-game and the existence
of closed specialisations. -/
theorem first_collectionwise [CollectionwiseHausdorffSpace X] (h : THalfSpace X) :
    FirstCountableTopology X :=
  first_half h fun _ hx _ hf hd ↦ separate_collectionwise h.closedPoint hf
    (by rwa [hx.closure_eq])

end TopologyByExample.WSpace
