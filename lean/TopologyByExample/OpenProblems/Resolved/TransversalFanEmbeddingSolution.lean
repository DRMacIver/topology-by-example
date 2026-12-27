/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.TransversalFanAdapter
public import TopologyByExample.Spaces.TransversalFanWeight
public import TopologyByExample.OpenProblems.PearlTopologyProceedings2

/-!
# Van Douwen's question for a point-countable base

In the model with small λ-sets and large dominating number, countable
transversals preclude an embedding even in a separable regular first
countable space.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.OpenProblems.Resolved.TransversalFanEmbeddingSolution

open TransversalFans CompactTraceAdapter PearlTopologyProceedings2 PsiPartitions

/-- The negative consistency direction of TBE-OP-4118. -/
theorem op4118 (h : SmallLambdaLargeD) :
    ¬ RudinE4PointCountableBaseMooreWeightCEmbedsSeparableMoore := by
  intro hr
  obtain ⟨Y, _, e, hm, hs, he⟩ := hr (Data.allCountable ℝ).Space
    (moore (Data.allCountable ℝ).moore) (Data.allCountable_pc ℝ)
    (weight Data.allCountable_weight)
  exact no_embedding Data.allCountable_tests h e hm hs he

end TopologyByExample.OpenProblems.Resolved.TransversalFanEmbeddingSolution
