/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.MonographQuestions
import TopologyByExample.Spaces.PrueferHalfPlane

/-!
# Local path connectedness of the Prüfer half-plane

The charts of the Prüfer half-plane make it locally path connected.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

open TopologyByExample.OpenProblems.Solutions.Sweep30E1

namespace TopologyByExample.OpenProblems.Resolved.PruferHalfCharts

/-- TBE-OP-11703. The Prüfer half-plane is locally path connected and nonnormal. -/
public theorem halfPlane : FrontierMined.GeneralObstructionRowMUA11703 :=
  ⟨PruferHalf, inferInstance, PruferHalf.regularSpace, PruferHalf.not_normalSpace,
    PruferHalf.locallyPathConnectedSpace, PruferHalf.firstCountableTopology,
    PruferHalf.weaklyLocallyCompactSpace⟩

end TopologyByExample.OpenProblems.Resolved.PruferHalfCharts
