/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaScatteredLayers
public import TopologyByExample.Theorems.AlphaWeakClusterLayers
public import TopologyByExample.Theorems.AlphaWeakRankLocal
import TopologyByExample.Theorems.DomainTheoryCore

/-!
# Compact traces along weakly σ-discrete decompositions

Compact sets can be counted even when they need not be closed.
In the core-compact case, interpolation gives a bound on all
relatively compact sets.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.RadialMore.Weak

variable {X : Type*} [TopologicalSpace X] [Weak X] [WeaklySigmaDiscreteSpace X]

/-- Closedness of compact sets is enough. -/
theorem compact_layers_of_kc [KCSpace X] : CompactSetsCountable X := by
  have : T1Space X := ⟨fun _ ↦ KCSpace.isClosed_of_isCompact _ isCompact_singleton⟩
  exact fun K hk ↦ countable_closed_cc (KCSpace.isClosed_of_isCompact K hk)
    hk.isCountablyCompact

variable [T1Space X]

/-- A finite cover by interiors of compact neighbourhoods allows the
derivative estimate to be used on any compact set. -/
theorem compact_layers_of_local [WeaklyLocallyCompactSpace X] : CompactSetsCountable X := by
  refine WeaklySigmaDiscreteSpace.countable_traces IsCompact ?_
  intro S hs hd K hk
  choose L hl hn using fun x : X ↦ exists_compact_mem_nhds x
  obtain ⟨F, hf⟩ := hk.elim_finite_subcover (fun x ↦ interior (L x))
    (fun _ ↦ isOpen_interior) fun x _ ↦
      mem_iUnion.mpr ⟨x, mem_interior_iff_mem_nhds.mpr (hn x)⟩
  refine countable_trace hs (isOpen_biUnion fun _ _ ↦ isOpen_interior) (compact_below hk hf) ?_
  rw [inter_iUnion₂]
  exact F.finite_toSet.countable.biUnion fun i _ ↦
    (hd _ (hl i)).mono (inter_subset_inter Subset.rfl interior_subset)

/-- In a core-compact space, count all relatively compact traces by
interpolating before each application of the estimate. -/
theorem countable_layers_below [CoreCompactSpace X] {V : Set X}
    (h : WayBelowOpen V univ) : V.Countable := by
  refine WeaklySigmaDiscreteSpace.countable_traces (fun T ↦ WayBelowOpen T univ) ?_ V h
  intro S hs hd W hw
  obtain ⟨U, hu, hwu, hut⟩ := CoreCompactSpace.interpolate isOpen_univ hw
  exact countable_trace hs hu hwu (hd _ hut)

/-- Every point then has a countable open neighbourhood. -/
theorem locally_countable_layers_of_core [CoreCompactSpace X] : LocallyCountableSpace X := by
  constructor
  intro x
  obtain ⟨V, hv, hx, hw⟩ := CoreCompactSpace.exists_wayBelowOpen univ isOpen_univ x (mem_univ x)
  exact ⟨V, hv.mem_nhds hx, countable_layers_below hw⟩

end TopologyByExample.RadialMore.Weak
