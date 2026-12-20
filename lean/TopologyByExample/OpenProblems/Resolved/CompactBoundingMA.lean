/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.PorterWoodsMonkSetTheory
public import TopologyByExample.Axioms.Independence.MartinAxiomAleph1
import TopologyByExample.Axioms.PseudoIntersectionAlephOne
import TopologyByExample.OpenProblems.Resolved.PorterWoodsMonkSetTheory
import TopologyByExample.Spaces.CompactHausdorffBatch6SLSpaces

/-!
# The compact L-space principle and the bounding number under MA(ℵ₁)

Under MA(ℵ₁), both the premise and the conclusion of TBE-OP-0949 hold.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

open Cardinal TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.CompactBoundingMA
open SetTheory

/-- Every perfectly normal Hausdorff compactum is separable and ℵ₁ < 𝔟 under MA(ℵ₁). -/
public theorem both (h : MartinsAxiomKappa ℵ₁) :
    (∀ (X : Type) [TopologicalSpace X], CompactSpace X → T2Space X →
      PerfectlyNormalSpace X → SeparableSpace X) ∧ ℵ₁ < boundingNumber := by
  constructor
  · intro X _ _ _ _
    have : HereditarilySeparableSpace X :=
      CompactHausdorff.maAlephOne_compact_t2_perfectlyNormal_hereditarilySeparable h
    exact CompactHausdorff.hereditarilySeparable_separable
  · rw [TbeOp0511.boundingNumber_eq]
    exact (CardinalCharacteristics.aleph_one_lt_pseudoIntersectionNumber_of_maAlephOne h).trans_le
      CardinalCharacteristics.pseudoIntersectionNumber_le_boundingNumber

/-- TBE-OP-0949 under MA(ℵ₁). -/
public theorem op0949 (h : MartinsAxiomKappa ℵ₁) :
    PorterWoodsMonkSetTheory.CompactPerfectlyNormalSeparableImpliesBoundingGtAlephOne :=
  fun _ ↦ (both h).2

end TopologyByExample.OpenProblems.Solutions.CompactBoundingMA
