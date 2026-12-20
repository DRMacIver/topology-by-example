/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.CompactHausdorff
public import TopologyByExample.Theorems.CompactHausdorffBatch13WatsonFleissner
public import TopologyByExample.Theorems.CompactSequenceClosure
import TopologyByExample.Theorems.CompactHausdorffCore

/-!
# Two completely normal compact triples

Sequential compactness reduces the absence of convergent sequences to finiteness.
This excludes the entire triple regardless of weight or cellularity.
For Corson compacta, diamond for stationary systems forces hereditary paracompactness.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

open Cardinal

namespace TopologyByExample.OpenProblems.Resolved.CompletelyNormalCompactTriples

open CompactHausdorff

/-- The negative consistency direction of TBE-OP-4815. -/
public theorem not_op4815 (h : SetTheory.PFA ∧ towerNumber = 𝔠 ∧ SetTheory.OCAAleph1) :
    ¬ FrontierMined.ChFrontier26NotCountTightAndNotConvSeqAndT5 := by
  rintro ⟨X, t, hc, ht, hn, hs, hcn⟩
  have : SeqCompactSpace X := seqCompact_of_pfa_tower_coloring h.1 h.2.1 h.2.2
  have : Finite X := finite_of_seqCompact_not_hasNontrivialConvergentSequence hs
  have : HereditarilySeparableSpace X := countable_hereditarilySeparable
  exact hn hereditarilySeparable_countablyTight

/-- The negative consistency direction of TBE-OP-4813. -/
public theorem not_op4813 (h : OrdinalCombinatorics.DiamondForStationarySystems) :
    ¬ FrontierMined.ChFrontier24NotHparAndT5AndCorson := by
  rintro ⟨X, t, hc, ht, hn, hcn, hcor⟩
  exact hn (diamondStat_corsonCompact_completelyNormal_hereditarilyParacompact h)

end TopologyByExample.OpenProblems.Resolved.CompletelyNormalCompactTriples
