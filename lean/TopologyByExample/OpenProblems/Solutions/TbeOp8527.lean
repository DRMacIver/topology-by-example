/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard04
public import TopologyByExample.Theorems.UpperSetLinearOrder

/-!
# A completely normal ccc space of weight above the continuum (TBE-OP-8527)

The upper set topology on a well-order of cardinality `succ 𝔠` is completely normal and satisfies
the countable chain condition, but its weight exceeds `𝔠`
(`TopologyByExample.UpperSetLinearOrder`).

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Filter Topology TopologicalSpace Cardinal

namespace TopologyByExample.OpenProblems.Solutions.TbeOp8527

open TopologyByExample.UpperSetLinearOrder

/-- TBE-OP-8527 has a positive answer: the upper set topology on a well-order of cardinality
`succ 𝔠` is completely normal and satisfies the countable chain condition, but its weight
exceeds `𝔠`. -/
theorem curated100Frontier8527 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier8527 := by
  let α := (Order.succ 𝔠).ord.ToType
  let _ : TopologicalSpace α := Topology.upperSet α
  refine ⟨α, inferInstance, completelyNormalSpace_of_isUpperSet, ccc_of_isUpperSet, ?_⟩
  rintro ⟨B, hB, hcard⟩
  have hα : #α = Order.succ 𝔠 := by rw [mk_toType, card_ord]
  have := (mk_le_of_isTopologicalBasis hB).trans hcard
  rw [hα] at this
  exact (Order.lt_succ 𝔠).not_ge this


end TopologyByExample.OpenProblems.Solutions.TbeOp8527
