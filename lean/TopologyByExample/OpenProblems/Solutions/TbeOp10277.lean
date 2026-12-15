/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard07
public import TopologyByExample.Wip.FiniteT0FullFPPModelsCircle

/-!
# A finite Alexandrov-discrete non-contractible space with the fixed-point property (TBE-OP-10277)

The eleven-point finite `T₀` model of the circle `fppCircleElevenCode.Space` has the fixed-point
property and is not simply connected, hence not contractible; being finite, it is
Alexandrov-discrete.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp10277

open TopologyByExample.FinitePoset.MapSearch.FPPModels
open TopologyByExample.FinitePoset.Pi1Cert.Examples

/-- TBE-OP-10277 has a positive answer: the eleven-point model of the circle is
Alexandrov-discrete, has the fixed-point property and is not contractible. -/
theorem curated100Frontier10277 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10277 :=
  ⟨fppCircleElevenCode.Space, inferInstance, inferInstance, fppCircleEleven_fixedPointProperty,
    fun _ ↦ fppCircleEleven_not_simplyConnected
      (SimplyConnectedSpace.ofContractible fppCircleElevenCode.Space)⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp10277
