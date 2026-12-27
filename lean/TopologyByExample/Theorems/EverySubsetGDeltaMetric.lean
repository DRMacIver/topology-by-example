/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.EverySubsetGDeltaOrder
public import TopologyByExample.Theorems.EverySubsetGDeltaDimension
import Mathlib.Tactic.TypeStar

/-!
# Orderability and dimension of metrizable Q-spaces

For a metrizable space in which every subset is a Gδ, the existence of a
compatible linear order is equivalent to covering dimension at most zero.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.EverySubsetGDelta
/-- In a metrizable Q-space, orderability is equivalent to covering dimension at most zero. -/
theorem orderable_iff {X : Type*} [TopologicalSpace X] [MetrizableSpace X]
    (h : EverySubsetGDelta X) :
    (∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) ↔ CoveringDimLe X 0 := by
  refine ⟨fun ho ↦ ?_, linearlyOrderable_of_coveringDimLe_zero⟩
  have := generalizedOrdered_of_orderable ho
  exact coveringDimLe_zero_iff_ultranormal.mpr h.ultranormal

end TopologyByExample.EverySubsetGDelta
