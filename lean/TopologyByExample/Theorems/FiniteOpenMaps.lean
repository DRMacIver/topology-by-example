/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.OpenClosedPatches
public import Mathlib.Topology.Connected.LocallyConnected
public import Mathlib.Topology.Maps.Proper.Basic

/-!
# Local connectedness lifts through open closed maps with finite fibres

After localising near one point of a fibre, pull back a connected
neighbourhood of its image. Any separation upstairs would give two
clopen images downstairs, each hitting the distinguished value,
contrary to uniqueness in the restricted fibre.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Function Set Topology

namespace TopologyByExample

variable {X Y : Type*} {f : X → Y}

/-- Finiteness of every fibre persists under restriction. -/
theorem finite_fibres_subtype_map {A : Set X} {B : Set Y} (h : MapsTo f A B)
    (hf : ∀ y, (f ⁻¹' {y}).Finite) (y : B) : (Subtype.map f h ⁻¹' {y}).Finite := by
  apply ((hf y).preimage (f := (Subtype.val : A → X)) Subtype.val_injective.injOn).subset
  intro x hx
  exact congrArg Subtype.val (show Subtype.map f h x = y from hx)

variable [TopologicalSpace X] [TopologicalSpace Y]

/-- A continuous closed map to a compact space with finite fibres
has compact domain. -/
theorem compactSpace_of_finite_fibres [CompactSpace Y] (hf : Continuous f)
    (hc : IsClosedMap f) (hfin : ∀ y, (f ⁻¹' {y}).Finite) : CompactSpace X := by
  have hp := isProperMap_iff_isClosedMap_and_compact_fibers.mpr
    ⟨hf, hc, fun y ↦ (hfin y).isCompact⟩
  exact isCompact_univ_iff.mp (hp.isCompact_preimage isCompact_univ)

/-- A continuous open closed map with finite fibres lifts local
connectedness to any regular Hausdorff source. -/
theorem locallyConnectedSpace_of_open_closed_finite_fibres
    [T3Space X] [LocallyConnectedSpace Y] (hf : Continuous f)
    (ho : IsOpenMap f) (hc : IsClosedMap f) (hfin : ∀ y, (f ⁻¹' {y}).Finite) :
    LocallyConnectedSpace X := by
  apply locallyConnectedSpace_iff_connected_subsets.mpr
  intro x U hu
  obtain ⟨V, hv, h⟩ := exists_open_closed_patch hf ho hc (hfin (f x)) hu
  obtain ⟨W, hw, hwc, hsub⟩ := locallyConnectedSpace_iff_connected_subsets.mp
    ‹LocallyConnectedSpace Y› _ V hv
  obtain ⟨A, ha, hs, hn, hi, ho', hc', _⟩ := h W hsub
  have hw' := isPreconnected_iff_preconnectedSpace.mp hwc
  refine ⟨A, hn hw, isPreconnected_iff_preconnectedSpace.mpr ?_, hs⟩
  exact preconnectedSpace_of_isOpenMap_of_isClosedMap ho' hc' ⟨x, mem_of_mem_nhds (hn hw)⟩
    fun z hz ↦ Subtype.ext (hi z z.property (congrArg Subtype.val hz))

end TopologyByExample
