/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard06
public import TopologyByExample.Wip.FiniteT0FullFPPModelsCircle
public import TopologyByExample.Theorems.TriageBatch4Theorems

/-!
# A P-space with the fixed-point property that is not contractible (TBE-OP-9992)

A finite space is Alexandrov-discrete, hence a P-space
(`TopologyByExample.alexandrov_pSpace`). The
eleven-point finite `T₀` model of the circle `fppCircleElevenCode.Space` has the fixed-point
property and is not simply connected, hence not contractible.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp9992

open TopologyByExample.FinitePoset.MapSearch.FPPModels
open TopologyByExample.FinitePoset.Pi1Cert.Examples

/-- TBE-OP-9992 has a positive answer. -/
theorem curated100Frontier9992 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier9992 :=
  ⟨fppCircleElevenCode.Space, inferInstance, fppCircleEleven_fixedPointProperty, alexandrov_pSpace,
    fun _ ↦ fppCircleEleven_not_simplyConnected inferInstance⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp9992
