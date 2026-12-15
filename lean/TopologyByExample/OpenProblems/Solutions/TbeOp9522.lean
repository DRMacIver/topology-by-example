/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard06
public import TopologyByExample.Wip.FiniteT0FullFPPModelsCircle

/-!
# A finite space with the fixed-point property that is not simply connected (TBE-OP-9522)

The eleven-point finite `T₀` model of the circle `fppCircleElevenCode.Space` is finite, has the
fixed-point property and is not simply connected.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp9522

open TopologyByExample.FinitePoset.MapSearch.FPPModels
open TopologyByExample.FinitePoset.Pi1Cert.Examples

/-- TBE-OP-9522 has a positive answer. -/
theorem curated100Frontier9522 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier9522 :=
  ⟨fppCircleElevenCode.Space, inferInstance, inferInstance, fppCircleEleven_fixedPointProperty,
    fppCircleEleven_not_simplyConnected⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp9522
