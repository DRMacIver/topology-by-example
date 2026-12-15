/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard07
public import TopologyByExample.Wip.FiniteT0FullFPPModelsCircle

/-!
# A finite space with the fixed-point property that is not contractible (TBE-OP-10042)

The eleven-point finite `T₀` model of the circle `fppCircleElevenCode.Space` is finite, has the
fixed-point property and is not simply connected, hence not contractible.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp10042

open TopologyByExample.FinitePoset.MapSearch.FPPModels
open TopologyByExample.FinitePoset.Pi1Cert.Examples

/-- TBE-OP-10042: the eleven-point model of the circle is finite and has the fixed-point property,
but is not contractible. -/
theorem curated100Frontier10042 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10042 :=
  ⟨fppCircleElevenCode.Space, inferInstance, inferInstance, fppCircleEleven_fixedPointProperty,
    fun h ↦ fppCircleEleven_not_simplyConnected (@SimplyConnectedSpace.ofContractible _ _ h)⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp10042
