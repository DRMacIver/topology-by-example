/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PrefixLayers.Tails
public import TopologyByExample.Theorems.CompleteProperties

/-!
# Compact neighbourhoods at tips of a binary diagram

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.PrefixLayers

noncomputable section

open Function

variable {I K : Type} [TopologicalSpace K]

namespace Diagram

open Space

variable (d : Diagram I K)

variable [CompactSpace K]

/-- A neighbourhood of a tip contains all but finitely many of the
compact pieces of its wing. -/
theorem compact_wing (i : I) : IsCompact (d.wing i 0) := by
  let V (n : ℕ) := d.fibre (d.key i n) '' d.region i
  refine isCompact_iff_ultrafilter_le_nhds'.mpr fun p hp ↦ ?_
  by_cases h : ∃ n, V n ∈ p
  · obtain ⟨n, hn⟩ := h
    have hc : IsCompact (V n) := (d.clopen i).isClosed.isCompact.image (d.continuous_fibre _)
    obtain ⟨z, hz, hl⟩ := hc.ultrafilter_le_nhds' p hn
    exact ⟨z, Or.inr (mem_iUnion₂.mpr ⟨n, Nat.zero_le _, hz⟩), hl⟩
  refine ⟨tip i, (d.tip_wing i i 0).mpr rfl, fun U hu ↦ ?_⟩
  obtain ⟨m, hm⟩ := d.wing_basis hu
  have he : (⋃ n ∈ Iio m, V n)ᶜ ∈ p := by
    apply Ultrafilter.compl_mem_iff_notMem.mpr
    intro he
    obtain ⟨n, _, hn⟩ := (Ultrafilter.finite_biUnion_mem_iff (finite_Iio m)).mp he
    exact h ⟨n, hn⟩
  refine mem_of_superset (inter_mem hp he) fun z hz ↦ hm ?_
  rcases hz.1 with htip | hv
  · exact Or.inl htip
  obtain ⟨n, -, hn⟩ := mem_iUnion₂.mp hv
  have hmn : m ≤ n := le_of_not_gt fun h' ↦ hz.2 (mem_iUnion₂.mpr ⟨n, h', hn⟩)
  exact Or.inr (mem_iUnion₂.mpr ⟨n, hmn, hn⟩)

theorem compact_neighbourhoods : WeaklyLocallyCompactSpace d.Space := by
  refine ⟨fun z ↦ ?_⟩
  cases z with
  | tip i => exact ⟨_, d.compact_wing i, d.wing_mem i 0⟩
  | layer s x => exact ⟨_, isCompact_range (d.continuous_fibre s),
      (d.open_fibre s).isOpen_range.mem_nhds (mem_range_self x)⟩

theorem cech [T2Space d.Space] : CechCompleteSpace d.Space := by
  have := d.compact_neighbourhoods
  exact CechCompleteSpace.of_weaklyLocallyCompact

end Diagram

end

end TopologyByExample.PrefixLayers
