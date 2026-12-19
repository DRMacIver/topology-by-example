/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Implications
import TopologyByExample.Theorems.PolishCdhPairs

/-!
# TBE-OP-4917

Strong 2-homogeneity yields the requested swap of any two points.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4917

/-- Connected Polish CDH spaces are bihomogeneous without a local compactness hypothesis. -/
public theorem proved : FrontierMined.SharpnessPolishConnectedCdhBihomogeneousNoLc := by
  intro X _ _ _ _ _
  have : StronglyTwoHomogeneousSpace X := PolishSpaces.connected_polish_cdh_stronglyTwoHomogeneous
  exact HomeoGroups.stronglyTwoHomogeneous_bihomogeneous

end TopologyByExample.OpenProblems.Solutions.TbeOp4917
