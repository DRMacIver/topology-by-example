/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.RankedTracePairs
public import TopologyByExample.Spaces.RankedTraceCompact

/-!
# Compact connected subspaces of a proper analytic extension

Any nondegenerate connected subspace contains a full closed trace.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.RankedTrace

variable {X : Type} [TopologicalSpace X] {r : X ≃ Branch}

theorem compact_component (hr : Continuous r) (hn : ¬CompactSpace X)
    {A : Set (Space r)} (ha : IsCompact A) (hc : IsPreconnected A) : A.Subsingleton := by
  have avoid (x y : Space r) (hx : x ∈ A) (hy : y ∈ A) (h : out x < out y) : False := by
    obtain ⟨g, hg⟩ := insert_copy h
    have hs := hg.trans ((hc.image out continuous_out.continuousOn).Icc_subset
      (mem_image_of_mem _ hx) (mem_image_of_mem _ hy))
    have hsub : out ⁻¹' g.copy ⊆ A :=
      (preimage_mono hs).trans (preimage_image_eq _ out.injective).le
    exact hn ((trace_compact_iff hr g).mp
      (ha.of_isClosed_subset (g.compact.isClosed.preimage continuous_out) hsub))
  intro x hx y hy
  exact out.injective (le_antisymm (not_lt.mp (avoid y x hy hx)) (not_lt.mp (avoid x y hx hy)))

theorem no_paths (hr : Continuous r) (hn : ¬ CompactSpace X) :
    TotallyPathDisconnectedSpace (Space r) := by
  refine ⟨?_⟩
  rintro x y ⟨p⟩
  exact compact_component hr hn (isCompact_range p.continuous)
    (isPreconnected_range p.continuous) ⟨0, p.source⟩ ⟨1, p.target⟩

end TopologyByExample.RankedTrace
