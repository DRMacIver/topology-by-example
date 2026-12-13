/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Domains
import TopologyByExample.Spaces.OpenProblemFrontierSpaces
public import TopologyByExample.Theorems.DomainTheoryCore

/-!
# The uncountable Johnstone dcpo witnesses TBE-OP-5137

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open TopologyByExample TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5137

open FrontierMined OpenProblemFrontierSpaces
open OpenProblemFrontierSpaces.UncountableJohnstoneDcpo

/-- Resolution of TBE-OP-5137. -/
theorem proved :
    NonHausdorffDomainTheoryRowMUA4x019WellFilteredAndScottAndNotLocallyCompaH5762F4 := by
  have := t0Space
  have := wellFilteredSpace
  exact ⟨UncountableJohnstoneDcpo, inferInstance, not_coherentSpace,
    fun _ ↦ not_soberSpace soberSpace_of_wellFiltered_of_locallyCompact,
    scottTopologySpace, t0Space, wellFilteredSpace⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5137
