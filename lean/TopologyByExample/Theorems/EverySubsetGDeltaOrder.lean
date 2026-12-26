/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.EverySubsetGDeltaCompact
public import TopologyByExample.Theorems.OrderExtra
public import TopologyByExample.Theorems.LeafBundle022
public import TopologyByExample.Theorems.SparseTwin006
import Mathlib.Tactic.TypeStar

/-!
# Generalized ordered Q-spaces

Preconnected subspaces inherit the generalized order and, by connectedness,
have the order topology. Local compactness forces them to be scattered.
The resulting total disconnectedness yields clopen separators.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.EverySubsetGDelta
variable {X : Type*} [TopologicalSpace X]

/-- Every generalized ordered space in which all subsets are Gδ is totally disconnected. -/
theorem totallyDisconnected [GeneralizedOrderedSpace X] (h : EverySubsetGDelta X) :
    TotallyDisconnectedSpace X := by
  constructor
  intro S _ hc
  have : GeneralizedOrderedSpace S := generalizedOrdered_of_embedding IsEmbedding.subtypeVal
  have : PreconnectedSpace S := Subtype.preconnectedSpace hc
  obtain ⟨o, ho⟩ := GeneralizedOrderedSpace.orderable_of_connected (X := S)
  have : LocallyCompactSpace S := locallyCompactSpace_of_preconnectedSpace_orderTopology
  have := (h.subtype S).scattered_of_weakly_locally_compact
  have := subsingleton_of_preconnected_totallyDisconnected (α := S)
  exact fun x hx y hy ↦ congrArg Subtype.val (Subsingleton.elim (⟨x, hx⟩ : S) ⟨y, hy⟩)

/-- Under the Q-space condition a generalized order gives clopen separators. -/
theorem ultranormal [GeneralizedOrderedSpace X] (h : EverySubsetGDelta X) :
    UltranormalSpace X := by
  have := h.totallyDisconnected
  exact GeneralizedOrderedSpace.ultranormal

/-- Compact Hausdorff Q-spaces are countable. -/
theorem countable [CompactSpace X] [T2Space X] (h : EverySubsetGDelta X) :
    Countable X := by
  have := h.scattered_of_weakly_locally_compact
  exact countable_of_scattered_gdelta fun _ ↦ h _

end TopologyByExample.EverySubsetGDelta
