/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard06
public import TopologyByExample.Theorems.OrderTopologyNotMeagre

/-!
# TBE-OP-9802

No linearly orderable space is meagre and fails to be zero-dimensional.

The lemmas are in `TopologyByExample.OrderTopologyNotMeagre`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace
open TopologyByExample
open TopologyByExample.OpenProblems.FrontierMined
open TopologyByExample.OrderTopologyNotMeagre

namespace TopologyByExample.OpenProblems.Solutions.TbeOp9802

/-- `TBE-OP-9802`: no linearly orderable space is meagre and fails to be zero-dimensional. -/
theorem not_curated100Frontier9802 : ¬Curated100Frontier9802 := by
  rintro ⟨X, t, ⟨o, ho⟩, hm, hz⟩
  have htd : ¬TotallyDisconnectedSpace X := fun h ↦
    hz (@OrderTopologyZeroDimensional.zeroDimensionalSpace X t o ho h)
  have : ∃ s : Set X, IsPreconnected s ∧ ∃ p ∈ s, ∃ q ∈ s, p < q := by
    by_contra h
    push Not at h
    exact htd ⟨fun s _ hs p hp q hq ↦ le_antisymm (h s hs q hq p hp) (h s hs p hp q hq)⟩
  obtain ⟨s, hs, p, hp, q, hq, hpq⟩ := this
  exact hm (not_isMeagre_univ (fun C hC hpC ↦ hs.subset_isClopen hC ⟨p, hp, hpC⟩ hq) hpq)

end TopologyByExample.OpenProblems.Solutions.TbeOp9802
