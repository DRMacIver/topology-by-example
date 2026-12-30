/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SelectionRegularClosed
public import TopologyByExample.Theorems.LocalCountability
public import TopologyByExample.Theorems.FeebleCompactness

/-!
# Lindelöf neighbourhoods in regular feebly compact spaces

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.FeeblyCompactSpace

noncomputable section

variable {X : Type*} [TopologicalSpace X] [RegularSpace X]

/-- Inside any Lindelöf neighbourhood there is a compact neighbourhood. -/
theorem compact_inside (h : FeeblyCompactSpace X) {x : X} {S : Set X}
    (hl : IsLindelof S) (hs : S ∈ 𝓝 x) :
    ∃ K ⊆ S, IsCompact K ∧ K ∈ 𝓝 x := by
  obtain ⟨K, hk, hc, hsub⟩ := exists_mem_nhds_isClosed_subset hs
  let U := interior K
  have ho : IsOpen U := isOpen_interior
  have hx : x ∈ U := mem_interior_iff_mem_nhds.mpr hk
  have hu : closure U ⊆ S := (closure_minimal interior_subset hc).trans hsub
  have : LindelofSpace (closure U) :=
    isLindelof_iff_lindelofSpace.mp (hl.of_isClosed_subset isClosed_closure hu)
  have hf := h.closure_open ho
  exact ⟨closure U, hu, isCompact_iff_compactSpace.mpr hf.quasiHClosed.compact,
    mem_of_superset (ho.mem_nhds hx) subset_closure⟩

theorem weakly_locally_compact [h : LocallyLindelofSpace X] (hf : FeeblyCompactSpace X) :
    WeaklyLocallyCompactSpace X := by
  constructor
  intro x
  obtain ⟨S, hs, hl⟩ := h.out x
  obtain ⟨K, -, hk, hx⟩ := hf.compact_inside hl hs
  exact ⟨K, hk, hx⟩

end

end TopologyByExample.FeeblyCompactSpace
