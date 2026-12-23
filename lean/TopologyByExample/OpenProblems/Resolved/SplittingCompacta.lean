/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.CompactHausdorff
public import TopologyByExample.Theorems.SplittingCompacta.Normal

/-!
# Catalogue statements decided by the splitting principle

The compact space given by the splitting principle is countably tight and not sequential, as asked
in TBE-OP-1340, and completely normal and not sequentially compact, as asked in TBE-OP-1343.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

namespace TopologyByExample.OpenProblems.SplittingCompacta

open FrontierMined TopologyByExample.SplittingCompacta CompactHausdorff

private theorem not_seqCompactSpace {X : Type} [TopologicalSpace X] [Infinite X]
    (h : ¬ HasNontrivialConvergentSequence X) : ¬ SeqCompactSpace X := fun _ ↦
  h (seqCompact_infinite_hasNontrivialConvergentSequence (not_finite_iff_infinite.mpr ‹_›))

/-- TBE-OP-1340 holds under the splitting principle: a countably tight compact Hausdorff space need
not be sequential. -/
theorem op1340_of_splittingPrinciple (h : SplittingPrinciple) :
    ChZfcBoundary02NotSequentialAndCountTight := by
  obtain ⟨X, _, _, _, _, _, _, hX⟩ := h.exists_compactum
  exact ⟨X, inferInstance, inferInstance, inferInstance,
    fun _ ↦ not_seqCompactSpace hX inferInstance, hereditarilySeparable_countablyTight⟩

/-- TBE-OP-1343 holds under the splitting principle: a completely normal compact Hausdorff space
need not be sequentially compact. -/
theorem op1343_of_splittingPrinciple (h : SplittingPrinciple) :
    ChZfcBoundary05NotSeqCompactAndT5 := by
  obtain ⟨X, _, _, _, _, _, _, hX⟩ := h.exists_compactum
  exact ⟨X, inferInstance, inferInstance, inferInstance, not_seqCompactSpace hX, inferInstance⟩

end TopologyByExample.OpenProblems.SplittingCompacta
