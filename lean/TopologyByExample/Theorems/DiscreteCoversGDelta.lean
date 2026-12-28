/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.GDeltaProperties
public import TopologyByExample.Theorems.CountableCompactSubsets
public import TopologyByExample.Theorems.CompactRefinementCovers
import all TopologyByExample.Theorems.CompactRefinementCovers
import TopologyByExample.Theorems.GDeltaLindelof

/-!
# Countable compact sets from Gδ points

Both Δ-spaces and σ-discrete spaces have Lindelöf Gδ modifications
on compact subspaces. With Gδ points these modifications are discrete.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology

namespace TopologyByExample.CompactRefinements

/-- No separation beyond the singleton Gδ hypothesis is needed. -/
theorem compactSetsCountable {X : Type*} [TopologicalSpace X]
    (h : DeltaSetSpace X ∨ SigmaDiscreteSpace X) (hg : ∀ x : X, IsGδ ({x} : Set X)) :
    CompactSetsCountable X := by
  intro K hk
  exact countable_coe_iff.mp ((compact_modification h K hk).countable
    (gdeltaPoints_of_injective continuous_subtypeVal Subtype.val_injective hg))

end TopologyByExample.CompactRefinements
