/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.MonographQuestions
import TopologyByExample.Spaces.ConeLexicographicSquare
import TopologyByExample.Spaces.SparseTwin001
import TopologyByExample.Spaces.LongCircle
import TopologyByExample.Theorems.Consolidated.Sweep30Part02
import TopologyByExample.Theorems.WedgeAndTailProperties
import TopologyByExample.Theorems.SparseTwin012

/-!
# Locally compact examples from the Prüfer half-plane and the comb

The Prüfer half-plane supplies nonnormality in first countable spaces.
Wedging with the comb allows path connectedness without local connectedness.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

open TopologicalSpace
open TopologyByExample.OpenProblems.Solutions.Sweep30E1
open TopologyByExample.OpenProblems.Solutions.Sweep30E2Wedges

namespace TopologyByExample.OpenProblems.Resolved.LocallyCompactCombWedges

local instance : T2Space PruferHalf := PruferHalf.t2Space
local instance : RegularSpace PruferHalf := PruferHalf.regularSpace
local instance : PreconnectedSpace PruferHalf := PruferHalf.preconnectedSpace
local instance : FirstCountableTopology PruferHalf := PruferHalf.firstCountableTopology
local instance : LocallyConnectedSpace PruferHalf := PruferHalf.locallyConnectedSpace
local instance : WeaklyLocallyCompactSpace PruferHalf := PruferHalf.weaklyLocallyCompactSpace
local instance : Nonempty PruferHalf := ⟨.bdy 0 0⟩
local instance : HasClosedPoint PruferHalf := hasClosedPoint_of_t1Space
local instance : HasClosedPoint CombSpace := hasClosedPoint_of_t1Space
local instance : HasClosedPoint ℝ := hasClosedPoint_of_t1Space
local instance : HasClosedPoint ConeLexicographicSquare := hasClosedPoint_of_t1Space

/-- TBE-OP-11718. The sum disconnects the space. -/
public theorem line : FrontierMined.GeneralObstructionRowMUA11718 := by
  have := PruferHalf.not_normalSpace
  refine ⟨PruferHalf ⊕ ℝ, inferInstance, ?_⟩
  sweep30SumTac

/-- TBE-OP-11677. Attach the comb at a closed point. -/
public theorem comb : FrontierMined.GeneralObstructionRowMUA11677 := by
  have := PruferHalf.not_normalSpace
  have := CombSpace.not_locallyPathConnectedSpace
  refine ⟨ClosedPointWedge PruferHalf CombSpace, inferInstance, ?_⟩
  sweep30WedgeTac

private theorem real_not_cc : ¬CountablyCompactSpace ℝ := by
  intro h
  have : CompactSpace ℝ := LindelofSpace.compactSpace
  exact noncompact_univ ℝ isCompact_univ

/-- TBE-OP-11709. The cone obstructs perfect normality. -/
public theorem cone : FrontierMined.GeneralObstructionRowMUA11709 := by
  have := CombSpace.not_locallyConnectedSpace
  have := ConeLexicographicSquare.not_perfectlyNormalSpace
  have : ¬SeqCompactSpace ℝ := fun _ ↦ real_not_cc inferInstance
  refine ⟨ClosedPointWedge ConeLexicographicSquare (ClosedPointWedge CombSpace ℝ),
    inferInstance, ?_⟩
  sweep30WedgeTac

/-- TBE-OP-11734. The same space also fails separability. -/
public theorem nonseparable : FrontierMined.GeneralObstructionRowMUA11734 := by
  have := CombSpace.not_locallyConnectedSpace
  have := ConeLexicographicSquare.not_perfectlyNormalSpace
  have := ConeLexicographicSquare.not_separableSpace
  have : ¬SeqCompactSpace ℝ := fun _ ↦ real_not_cc inferInstance
  refine ⟨ClosedPointWedge ConeLexicographicSquare (ClosedPointWedge CombSpace ℝ),
    inferInstance, ?_⟩
  sweep30WedgeTac

private abbrev C := OnePoint OpenLongRay

local instance : T2Space C := t2Space_onePoint_iff.mpr ⟨inferInstance, inferInstance⟩
local instance : PathPreconnectedSpace C := LongCircle.pathPreconnectedSpace
local instance : LocallyConnectedSpace C := LongCircle.locallyConnectedSpace
local instance : LocallyConnectedSpace LongRay := locallyConnectedSpace_of_orderTopology
local instance : HasClosedPoint C := hasClosedPoint_of_t1Space

/-- TBE-OP-11696. The long circle has uncountable character at infinity. -/
public theorem circle : FrontierMined.GeneralObstructionRowMUA11696 := by
  have : CompletelyNormalSpace C := completelyNormalSpace_onePoint
  have := CombSpace.not_locallyConnectedSpace
  have : ¬FirstCountableTopology C := fun _ ↦ LongCircle.not_sequentialSpace inferInstance
  have : ¬CompactSpace ℝ := fun _ ↦ noncompact_univ ℝ isCompact_univ
  refine ⟨ClosedPointWedge C (ClosedPointWedge CombSpace ℝ), inferInstance, ?_⟩
  sweep30WedgeTac

/-- TBE-OP-11723. The product supplies a closed nonnormal plank. -/
public theorem plank : FrontierMined.GeneralObstructionRowMUA11723 := by
  have : HasClosedPoint (LongRay × C) := hasClosedPoint_of_t1Space
  have := not_normalSpace_longRay_prod_onePoint_openLongRay
  have : ¬LocallyPathConnectedSpace (LongRay × C) := fun h ↦
    LongCircle.not_locallyPathConnectedSpace (locallyPathConnectedSpace_prod_iff.mp h).2
  have := real_not_cc
  refine ⟨ClosedPointWedge (LongRay × C) ℝ, inferInstance, ?_⟩
  sweep30WedgeTac

end TopologyByExample.OpenProblems.Resolved.LocallyCompactCombWedges
