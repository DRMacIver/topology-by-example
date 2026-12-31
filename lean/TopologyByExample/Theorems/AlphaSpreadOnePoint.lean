/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CountableSpread
public import Mathlib.Topology.Compactification.OnePoint.Basic

/-!
# Countable spread and one-point compactification

A discrete set has a discrete trace on the original space and gains
at most one point at infinity.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set OnePoint

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

/-- Countable spread is preserved and reflected by one-point compactification. -/
theorem onePoint_countableSpread_iff : CountableSpread (OnePoint X) ↔ CountableSpread X := by
  refine ⟨fun _ ↦ countableSpread_of_embedding isOpenEmbedding_coe.isEmbedding,
    fun _ ↦ ⟨fun D hd ↦ ?_⟩⟩
  have hc := CountableSpread.out _ (hd.preimage continuous_coe.continuousOn coe_injective)
  refine ((hc.image ((↑) : X → OnePoint X)).insert ∞).mono ?_
  intro y hy
  cases y with
  | infty => exact mem_insert _ _
  | coe x => exact mem_insert_of_mem _ ⟨x, hy, rfl⟩

end TopologyByExample
