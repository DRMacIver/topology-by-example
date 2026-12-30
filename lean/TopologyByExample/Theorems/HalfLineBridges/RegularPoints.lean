/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.HalfLineBridges.LeafTrace
public import TopologyByExample.Theorems.HalfLineBridges.Cover
import Mathlib.Tactic.NormNum

/-!
# Closed neighbourhoods on the two circles

Small compact arcs in a shared interval, or in a part of one circle
avoiding the other, are closed provided the centres cannot see them.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.HalfLineBridges

/-- A point with a basis of closed neighbourhoods. -/
def RegularPoint {Y : Type*} [TopologicalSpace Y] (y : Y) :=
  ∀ U ∈ 𝓝 y, ∃ V ∈ 𝓝 y, IsClosed V ∧ V ⊆ U

namespace Bands

open Circles

local instance two_pos : Fact (0 < (2 : ℝ)) := ⟨by norm_num⟩

variable {Y : Type*} [TopologicalSpace Y]

theorem chart_trace {Z : Type*} [TopologicalSpace Z] [T2Space Z] {f : Z → Y}
    (hf : IsOpenEmbedding f) {U K : Set Y}
    (hu : U ⊆ range f ∨ Disjoint U (range f)) (hk : IsCompact K) (hs : K ⊆ U)
    {y : Y} (hy : y ∈ range f) (hy' : y ∈ closure K) : y ∈ K := by
  have hkc : IsClosed (f ⁻¹' K) := by
    rcases hu with h | h
    · refine IsCompact.isClosed (hf.isInducing.isCompact_iff.mpr ?_)
      rwa [image_preimage_eq_inter_range, inter_eq_self_of_subset_left (hs.trans h)]
    have hh : f ⁻¹' K = ∅ :=
      eq_empty_of_forall_notMem (fun z hz ↦ disjoint_left.mp h (hs hz) (mem_range_self z))
    rw [hh]
    exact isClosed_empty
  obtain ⟨z, rfl⟩ := hy
  exact (closure_minimal Subset.rfl hkc)
    (hf.isOpenMap.preimage_closure_subset_closure_preimage (show z ∈ f ⁻¹' closure K from hy'))

variable {X : Type} (T : Layout X) [Countable T.leaf]

theorem regular_of_support {y : Space T} {U : Set (Space T)} (ho : U ∈ 𝓝 y)
    (hc : ∀ x, embed T x ∉ closure U)
    (ha : U ⊆ range (blocks T) ∨ Disjoint U (range (blocks T)))
    (hb : U ⊆ range (bridges T) ∨ Disjoint U (range (bridges T))) : RegularPoint y := by
  intro V hv
  have hy := mem_of_mem_nhds ho
  obtain ⟨f, hf, z, rfl⟩ : ∃ f : Loop → Space T, IsOpenEmbedding f ∧ ∃ z, f z = y := by
    rcases cases_cover T y with ⟨x, rfl⟩ | h | h
    · exact (hc x (subset_closure hy)).elim
    · exact ⟨_, open_blocks T, h⟩
    exact ⟨_, open_bridges T, h⟩
  obtain ⟨K, hk, hs, hkc⟩ := LocallyCompactSpace.local_compact_nhds z _
    (hf.continuous.continuousAt.preimage_mem_nhds (inter_mem ho hv))
  have hsub := image_subset_iff.mpr hs
  have hsu := hsub.trans inter_subset_left
  have hcm := hkc.image hf.continuous
  refine ⟨_, hf.image_mem_nhds.mpr hk, isClosed_of_closure_subset ?_,
    hsub.trans inter_subset_right⟩
  intro y hy'
  rcases cases_cover T y with ⟨x, rfl⟩ | h | h
  · exact (hc x (closure_mono hsu hy')).elim
  · exact chart_trace (open_blocks T) ha hcm hsu h hy'
  exact chart_trace (open_bridges T) hb hcm hsu h hy'

end Bands

end TopologyByExample.HalfLineBridges
