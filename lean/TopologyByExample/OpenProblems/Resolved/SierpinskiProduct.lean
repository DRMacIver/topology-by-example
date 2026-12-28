/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.RecentProgress3Part2
import TopologyByExample.Axioms.CichonDiagram
import TopologyByExample.Theorems.Consolidated.TbeOp1003

/-!
# The Sierpiński product implication under Martin's axiom

A Sierpiński set implies that the covering number of the meagre ideal equals ℵ₁.
Martin's axiom at ℵ₁ rules this out, making the product implication vacuous.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

namespace TopologyByExample.OpenProblems.Resolved.SierpinskiProduct

open RecentProgress3Part2 CardinalCharacteristics

/-- The positive consistency direction of TBE-OP-4364. -/
public theorem of_ma (h : SetTheory.MartinsAxiomKappa (Cardinal.aleph 1)) :
    BabinkostovaScheepersSierpinskiTimesCSpaceIsCSpace := by
  intro X Y _ hx
  exfalso
  apply maAlephOne_implies_not_meagreCoveringNumber_eq_aleph_one h
  apply SetTheory.existsSierpinskiSet_implies_meagreCoveringNumber_eq_aleph_one
  exact ⟨X, hx.1, fun N hn ↦ hx.2 N
    ((Solutions.TbeOp1003.isElemNull_iff_volume_eq_zero N).mpr hn)⟩

end TopologyByExample.OpenProblems.Resolved.SierpinskiProduct
