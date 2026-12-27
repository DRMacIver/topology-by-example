/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard04
public import TopologyByExample.Axioms.SetTheoryFoundation
import TopologyByExample.Spaces.CompactHausdorffBatch4Independence
import TopologyByExample.Spaces.ClopenTowerPoint

/-!
# A perfectly normal σ-compact space of uncountable tightness

Diamond supplies both a Suslin double arrow and CH. A tower of clopen
sets avoiding countable subsets determines the neighbourhoods of a new
point attached to countably many copies of the double arrow.

The existence of such a space from a Suslin line is Corollary 2.4 of Juhász and
van Mill, arXiv:2411.04523.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

open TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved

/-- The positive consistency direction of TBE-OP-8609. -/
public theorem op8609_of_diamond (h : OrdinalCombinatorics.Diamond) :
    FrontierMined.Curated100Frontier8609 := by
  let L := SuslinLine.chosenLine (SetTheory.existsBinarySouslinTree_of_diamond h)
  let K := SuslinDoubleArrow.Space L
  have : CompactSpace K := SuslinDoubleArrow.compactSpace L
  have : Nonempty K := SuslinDoubleArrow.nonempty L
  have : ZeroDimensionalSpace K := SuslinDoubleArrow.zeroDimensionalSpace L
  have : PerfectlyNormalSpace K := SuslinDoubleArrow.perfectlyNormalSpace L
  have : HereditarilyLindelofSpace K :=
    hereditarilyLindelofSpace_of_lindelofSpace_of_perfectlyNormalSpace
  obtain ⟨T⟩ := CountableAvoidance.nonempty_tower (X := K)
    (SuslinDoubleArrow.not_separableSpace L) (SuslinDoubleArrow.cardinalityAtMostContinuum L)
    (SetTheory.ch_of_diamond h)
  exact ⟨T.Space, inferInstance, perfectlyNormalSpace_of_regularSpace_of_hereditarilyLindelofSpace,
    inferInstance, T.not_countablyTight⟩

end TopologyByExample.OpenProblems.Resolved
