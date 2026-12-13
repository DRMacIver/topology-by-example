/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.OtherProperties
public import TopologyByExample.OpenProblems.Solutions.Sweep30E2Constructions
public import TopologyByExample.Spaces.PseudoArc

/-!
# TBE-OP-5257: Completely normal, connected, not Lindelöf, not path connected, separable

Proves
`FrontierMined.OtherPropertiesRowMUA5x129CompletelyNormalAndConnectedAndNotPathConnectedHB7CFA7`
using `PointedTail PseudoArcConstruction.Space x₀ LeftRay`, where `PseudoArcConstruction.Space` is a
compact metrizable connected non-path-connected space and `LeftRay` is non-Lindelöf and totally
ordered under specialization.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

open TopologyByExample TopologyByExample.OpenProblems.FrontierMined
open TopologyByExample.OpenProblems.Solutions.Sweep30E2Constructions

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5257

/-- `PointedTail PseudoArcConstruction.Space x₀ LeftRay` realizes TBE-OP-5257. -/
theorem proved :
    OtherPropertiesRowMUA5x129CompletelyNormalAndConnectedAndNotPathConnectedHB7CFA7 := by
  let x₀ : PseudoArcConstruction.Space := ⟨(0, 0), PseudoArcConstruction.zero_mem_carrier⟩
  have hnotPath : ¬PathPreconnectedSpace PseudoArcConstruction.Space := by
    intro h
    have : TotallyPathDisconnectedSpace PseudoArcConstruction.Space :=
      PseudoArcConstruction.totallyPathDisconnectedSpace
    obtain ⟨a, b, hab⟩ := exists_pair_ne PseudoArcConstruction.Space
    exact hab (TotallyPathDisconnectedSpace.eq_of_joined a b (h.joined a b))
  refine ⟨PointedTail PseudoArcConstruction.Space x₀ LeftRay, inferInstance, ⟨?_, ?_, ?_, ?_, ?_⟩⟩
  · exact PointedTail.completelyNormalSpace isClosed_singleton leftRay_specializes_total
  · exact PointedTail.preconnectedSpace
  · exact PointedTail.not_lindelofSpace_right LeftRay.not_lindelofSpace
  · exact PointedTail.not_pathPreconnectedSpace hnotPath
  · exact PointedTail.separableSpace

end TopologyByExample.OpenProblems.Solutions.TbeOp5257
