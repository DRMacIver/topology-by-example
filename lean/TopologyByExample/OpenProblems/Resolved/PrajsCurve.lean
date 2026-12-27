/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.ContinuaAndDimension
import TopologyByExample.OpenProblems.Resolved.Helpers.TbeOp1242
import TopologyByExample.Spaces.PrajsCurve.Example

/-!
# A counterexample to local connectedness of homogeneous curves

This is a negative answer to TBE-OP-0694, the theorem of Prajs.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open TopologyByExample.OpenProblems

namespace TopologyByExample.OpenProblems.Solutions

/-- An arcwise connected homogeneous one-dimensional metric continuum
need not be locally connected. -/
theorem not_arcwiseConnectedHomogeneousCurveLocallyConnected :
    ¬ ContinuaAndDimension.ArcwiseConnectedHomogeneousCurveLocallyConnected := by
  intro h
  obtain ⟨X, t, hn, hc, hk, ht, hm, hh, ha, h1, h0, hl⟩ := PrajsCurve.exists_curve
  exact hl (h X ⟨⟨hn, hc, hk, ht⟩, hm⟩ hh.out ha
    (TbeOp1242.coveringDimLe_of_coveringDimLe_shrink h1)
    (fun e ↦ h0 (TbeOp1242.coveringDimLe_shrink_of_coveringDimLe e)))

end TopologyByExample.OpenProblems.Solutions
