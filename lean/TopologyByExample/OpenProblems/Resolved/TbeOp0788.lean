/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.PearlTopologyProceedings1
public import TopologyByExample.OpenProblems.Resolved.T5RadialModel.HL
import TopologyByExample.OpenProblems.Resolved.Helpers.GeneralLayer008
import TopologyByExample.Theorems.Separation

/-!
# Nyikos's character bound for separable compact T₅ spaces

In the incidence model used for TBE-OP-4911, every compact Hausdorff completely
normal space satisfying the countable chain condition is hereditarily Lindelöf.
This gives countable character in the separable case of TBE-OP-0788.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

namespace TopologyByExample.OpenProblems.Resolved.TbeOp0788

open PearlTopologyProceedings1 CompactHausdorff Cardinal

/-- The positive side follows from the hypothesis certified by
`TopologyByExample.Forcing.ENS.incidenceConsistent`. -/
public theorem proved (h : Forcing.IncidenceTable.Principle) :
    PearlNewClassicNyikosSepCompactT5CharLtC := by
  intro X t hc ht hs
  have : HereditarilyLindelofSpace X :=
    hereditarilyLindelof_of_incidence h countableChainCondition_of_separableSpace
  have : PerfectlyNormalSpace X :=
    perfectlyNormalSpace_of_regularSpace_of_hereditarilyLindelofSpace
  exact (Solutions.TbeOp4634.topCharacter_le_aleph0_iff.mpr
    firstCountableTopology_of_countablyCompactSpace_of_perfectlyNormalSpace).trans_lt
    aleph0_lt_continuum

end TopologyByExample.OpenProblems.Resolved.TbeOp0788
