/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.Theorems.CountableCoherentDirected
public import TopologyByExample.Theorems.UniqueSequentialLimits

/-!
# Countable spaces with unique sequential limits are coherent

In a countable space with unique sequential limits, the intersection of two compact sets
is compact (hence every countable US space is coherent).

Extracted from `TopologyByExample.OpenProblems.Solutions.UltrafilterCoherence` (written by
Codex under the direction of Evgenii Pavlov) by Gemini (Google's AI model) working under
the direction of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample

/-- Every countable space with unique sequential limits is coherent. -/
theorem coherentSpace_of_countable_of_uniqueSequentialLimitsSpace
    {X : Type*} [TopologicalSpace X] [Countable X] [UniqueSequentialLimitsSpace X] :
    CoherentSpace X where
  isCompact_inter K L hk _ hl _ := by
    refine (Set.to_countable _).isLindelof.isCompact (IsCountablyCompact.of_seq_clusterPt ?_)
    intro s hs
    obtain ⟨φ, hf, h⟩ := CountableCoherentCore.exists_subsequence_converging_at_cluster_points s
    have he : ∀ᶠ n in atTop, (s ∘ φ) n ∈ K ∩ L := hf.eventually hs
    obtain ⟨a, ha, hat⟩ := hk.exists_mapClusterPt_of_frequently
      (he.mono fun _ h ↦ h.1).frequently
    obtain ⟨b, hb, hbt⟩ := hl.exists_mapClusterPt_of_frequently
      (he.mono fun _ h ↦ h.2).frequently
    obtain rfl := UniqueSequentialLimitsSpace.eq_of_tendsto (h _ hat) (h _ hbt)
    exact ⟨a, ⟨ha, hb⟩, hat.of_comp hf⟩

end TopologyByExample
