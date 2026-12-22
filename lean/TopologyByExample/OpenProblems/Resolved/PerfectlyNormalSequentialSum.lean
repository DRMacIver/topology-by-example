/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.MonographQuestions
public import TopologyByExample.Axioms.SetTheoryFoundation
import TopologyByExample.Spaces.CompactHausdorffOstaszewski
import TopologyByExample.Spaces.CompactSuslinInterval
import TopologyByExample.Operators.Sum
import TopologyByExample.Theorems.Compactness
import TopologyByExample.Theorems.WeissCountablyCompact

/-!
# Perfectly normal sequentially compact sums

The Suslin interval contributes nonseparability and Ostaszewski's space
contributes failure of σ-compactness.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

open Cardinal TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.PerfectlyNormalSequentialSum

/-- A sequentially compact perfectly normal witness under diamond. -/
public theorem op11689 (h : OrdinalCombinatorics.Diamond) :
    FrontierMined.GeneralObstructionRowMUA11689 := by
  let st := SetTheory.existsBinarySouslinTree_of_diamond h
  refine ⟨Ostaszewski.OstaszewskiSpace h ⊕ SuslinProductCone.Interval st, inferInstance,
    perfectlyNormalSpace_sum_iff.mpr ⟨inferInstance, inferInstance⟩,
    fun hs ↦ SuslinProductCone.interval_not_separable st (separableSpace_sum_iff.mp hs).2,
    fun hc ↦ ?_, seqCompactSpace_sum_iff.mpr ⟨inferInstance, inferInstance⟩⟩
  have := (sigmaCompactSpace_sum_iff.mp hc).1
  exact Ostaszewski.not_compactSpace_ostaszewskiSpace h LindelofSpace.compactSpace

/-- Under Martin's axiom at ℵ₁, Weiss's theorem precludes a witness. -/
public theorem not_op11689 (h : SetTheory.MartinsAxiomKappa ℵ₁) :
    ¬ FrontierMined.GeneralObstructionRowMUA11689 := by
  rintro ⟨X, t, hp, _, hs, hc⟩
  exact hs (sigmaCompactSpace_of_seqCompact_perfectlyNormal_of_maAlephOne h)

end TopologyByExample.OpenProblems.Resolved.PerfectlyNormalSequentialSum
