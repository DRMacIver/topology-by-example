/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.CompactHausdorff
public import TopologyByExample.Theorems.FanGuessing.Guessing
import TopologyByExample.Theorems.FanGuessing.Capture

/-!
# Catalogue statements decided by the fan guessing principle

The compact space given by the fan guessing principle is countably tight and not sequential, as
asked in TBE-OP-1340, and completely normal and not sequentially compact, as asked in TBE-OP-1343.

This file was written by Claude (Anthropic's AI model) and Codex (OpenAI's AI model) working
under the direction of David R. MacIver.
-/

public section

namespace TopologyByExample.OpenProblems.FanGuessing

open FrontierMined TopologyByExample.Capturing CompactHausdorff

private theorem not_seqCompactSpace {X : Type} [TopologicalSpace X] [Infinite X]
    (h : ¬ HasNontrivialConvergentSequence X) : ¬ SeqCompactSpace X := fun _ ↦
  h (seqCompact_infinite_hasNontrivialConvergentSequence (not_finite_iff_infinite.mpr ‹_›))

/-- The compactum supplied by the capturing principle answers TBE-OP-1340. -/
theorem op1340_of_capturing (h : CapturingPrinciple) :
    ChZfcBoundary02NotSequentialAndCountTight := by
  obtain ⟨X, _, _, _, _, _, _, hX⟩ := h.exists_compactum
  exact ⟨X, inferInstance, inferInstance, inferInstance,
    fun _ ↦ not_seqCompactSpace hX inferInstance, hereditarilySeparable_countablyTight⟩

/-- The same compactum answers TBE-OP-1343. -/
theorem op1343_of_capturing (h : CapturingPrinciple) :
    ChZfcBoundary05NotSeqCompactAndT5 := by
  obtain ⟨X, _, _, _, _, _, _, hX⟩ := h.exists_compactum
  exact ⟨X, inferInstance, inferInstance, inferInstance, not_seqCompactSpace hX, inferInstance⟩

/-- Fan guessing gives a countably tight compact Hausdorff space that is not sequential. -/
theorem op1340_of_fanGuessing (h : Capturing.FanGuessing) :
    ChZfcBoundary02NotSequentialAndCountTight :=
  op1340_of_capturing h.capturingPrinciple

/-- Fan guessing gives a completely normal compactum that is not sequentially compact. -/
theorem op1343_of_fanGuessing (h : Capturing.FanGuessing) :
    ChZfcBoundary05NotSeqCompactAndT5 :=
  op1343_of_capturing h.capturingPrinciple

end TopologyByExample.OpenProblems.FanGuessing
