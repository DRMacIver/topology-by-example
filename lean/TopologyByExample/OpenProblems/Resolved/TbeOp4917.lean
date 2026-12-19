/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Implications
import TopologyByExample.Theorems.PolishCutLine
import TopologyByExample.Theorems.HomeomorphismGroupCore

/-!
# Bihomogeneity of connected Polish CDH spaces

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

namespace TopologyByExample.OpenProblems.Solutions

/-- TBE-OP-4917. Strong 2-homogeneity permits any two points to be swapped. -/
public theorem TbeOp4917.proved :
    FrontierMined.SharpnessPolishConnectedCdhBihomogeneousNoLc := by
  intro X t hm hs hc hd
  have : StronglyTwoHomogeneousSpace X := PolishSpaces.connected_polish_cdh_stronglyTwoHomogeneous
  exact HomeoGroups.stronglyTwoHomogeneous_bihomogeneous

end TopologyByExample.OpenProblems.Solutions
