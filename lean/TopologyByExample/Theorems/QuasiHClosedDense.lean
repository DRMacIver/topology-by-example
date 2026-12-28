/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ClosureCovers
public import TopologyByExample.Theorems.SelectionConsequences

/-!
# Dense compact sets in quasi-H-closed spaces

A cover by interiors of compact neighbourhoods admits a finite selection
with dense union. The corresponding compact sets have dense compact union.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology

namespace TopologyByExample.QuasiHClosedSpace

variable {X : Type*} [TopologicalSpace X] [WeaklyLocallyCompactSpace X]

/-- A quasi-H-closed space in which every point has a compact neighbourhood
has a dense compact subset. -/
theorem compact_dense (h : QuasiHClosedSpace X) : ∃ K : Set X, IsCompact K ∧ Dense K := by
  classical
  let 𝒰 := {U : Set X | IsOpen U ∧ ∃ K : Set X, IsCompact K ∧ U ⊆ K}
  have hcov : ⋃₀ 𝒰 = univ := by
    refine eq_univ_of_forall fun x ↦ ?_
    obtain ⟨K, hk, hx⟩ := exists_compact_mem_nhds x
    exact mem_sUnion.mpr ⟨interior K, ⟨isOpen_interior, K, hk, interior_subset⟩,
      mem_interior_iff_mem_nhds.mpr hx⟩
  obtain ⟨F, hf, hd⟩ := iff_dense.mp h 𝒰 (fun _ hu ↦ hu.1) hcov
  choose K hk hs using fun U : F ↦ (hf U U.property).2
  refine ⟨⋃ U : F, K U, isCompact_iUnion hk, hd.mono ?_⟩
  intro x hx
  obtain ⟨U, hu, hx⟩ := mem_iUnion₂.mp hx
  exact mem_iUnion.mpr ⟨⟨U, hu⟩, hs ⟨U, hu⟩ hx⟩

/-- In a weakly locally compact quasi-H-closed space one compact set meets
every nonempty open set. -/
theorem compactBounded (h : QuasiHClosedSpace X) : CompactBoundedSpace X := by
  obtain ⟨K, hk, hd⟩ := h.compact_dense
  exact CompactBoundedSpace.of_compact_dense hk hd

/-- Weakly locally compact quasi-H-closed spaces are countably pracompact. -/
theorem countablyPracompact (h : QuasiHClosedSpace X) : CountablyPracompactSpace X := by
  obtain ⟨K, hk, hd⟩ := h.compact_dense
  exact CountablyPracompactSpace.of_compact_dense hk hd

end TopologyByExample.QuasiHClosedSpace
