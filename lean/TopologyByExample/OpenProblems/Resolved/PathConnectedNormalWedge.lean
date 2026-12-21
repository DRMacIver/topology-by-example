/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.MonographQuestions
import TopologyByExample.Spaces.ConeLexicographicSquare
import TopologyByExample.Spaces.LongCircle
import TopologyByExample.Theorems.WedgeAndTailProperties

/-!
# A path connected normal wedge

The long circle prevents first countability, the long ray prevents σ-compactness,
the real line prevents sequential compactness and the cone prevents complete normality.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

open TopologicalSpace
open TopologyByExample.OpenProblems.Solutions.Sweep30E2Wedges

namespace TopologyByExample.OpenProblems.Resolved.PathConnectedNormalWedge

private abbrev C := OnePoint OpenLongRay

local instance : T2Space C := t2Space_onePoint_iff.mpr ⟨inferInstance, inferInstance⟩
local instance : PathPreconnectedSpace C := LongCircle.pathPreconnectedSpace
local instance : LocallyConnectedSpace C := LongCircle.locallyConnectedSpace
local instance : LocallyConnectedSpace LongRay := locallyConnectedSpace_of_orderTopology
local instance : HasClosedPoint C := hasClosedPoint_of_t1Space
local instance : HasClosedPoint LongRay := hasClosedPoint_of_t1Space
local instance : HasClosedPoint ℝ := hasClosedPoint_of_t1Space
local instance : HasClosedPoint ConeLexicographicSquare := hasClosedPoint_of_t1Space

/-- TBE-OP-11712. Four locally compact spaces joined at a point. -/
public theorem wedge : FrontierMined.GeneralObstructionRowMUA11712 := by
  have := LongCircle.not_locallyPathConnectedSpace
  have := ConeLexicographicSquare.not_completelyNormalSpace
  have : ¬FirstCountableTopology C := fun _ ↦ LongCircle.not_sequentialSpace inferInstance
  have : ¬SigmaCompactSpace LongRay := fun _ ↦
    LongRay.not_compactSpace LindelofSpace.compactSpace
  have : ¬SeqCompactSpace ℝ := by
    intro h
    have : CompactSpace ℝ := LindelofSpace.compactSpace
    exact noncompact_univ ℝ isCompact_univ
  refine ⟨ClosedPointWedge (ClosedPointWedge C LongRay)
    (ClosedPointWedge ConeLexicographicSquare ℝ), inferInstance, ?_⟩
  sweep30WedgeTac

end TopologyByExample.OpenProblems.Resolved.PathConnectedNormalWedge
