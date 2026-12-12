/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.DomainTheoryProperties
public import TopologyByExample.Theorems.SmallClasses

/-!
# Coherence without a separation assumption

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

namespace TopologyByExample

/-- An intersection with a compact set in an anticompact space is finite, hence compact. -/
theorem coherentSpace_of_anticompactSpace {X : Type*} [TopologicalSpace X]
    [AnticompactSpace X] : CoherentSpace X where
  isCompact_inter s _ hs _ _ _ :=
    ((AnticompactSpace.finite_of_isCompact s hs).subset Set.inter_subset_left).isCompact

end TopologyByExample
