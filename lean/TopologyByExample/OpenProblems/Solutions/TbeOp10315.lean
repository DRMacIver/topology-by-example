/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard07
public import TopologyByExample.Wip.FiniteT0FullFPPModelsCircle
public import TopologyByExample.Theorems.TriageBatch4Theorems

/-!
# A P-space with the fixed-point property that is not simply connected (TBE-OP-10315)

The eleven-point finite `T₀` model of the circle `fppCircleElevenCode.Space` has the fixed-point
property and is not simply connected. Being finite, it is Alexandrov-discrete, hence a
`P`-space (`TopologyByExample.alexandrov_pSpace`).

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp10315

open TopologyByExample.FinitePoset.MapSearch.FPPModels
open TopologyByExample.FinitePoset.Pi1Cert.Examples

/-- TBE-OP-10315 has a positive answer: the eleven-point model of the circle has the
fixed-point property, is a `P`-space and is not simply connected. -/
theorem curated100Frontier10315 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10315 :=
  ⟨fppCircleElevenCode.Space, inferInstance, fppCircleEleven_fixedPointProperty,
    alexandrov_pSpace, fppCircleEleven_not_simplyConnected⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp10315
