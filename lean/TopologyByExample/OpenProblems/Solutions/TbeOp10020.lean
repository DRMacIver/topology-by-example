/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Wip.FiniteT0FullFPPModelsCircle
public import TopologyByExample.Theorems.Disconnectedness
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard06

/-!
# A scattered space with the fixed-point property that is not simply connected (TBE-OP-10020)

The eleven-point finite `T₀` model of the circle `fppCircleElevenCode.Space` has the fixed-point
property and is not simply connected; finite `T₀` spaces are scattered.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp10020

open TopologyByExample.FinitePoset.MapSearch.FPPModels
open TopologyByExample.FinitePoset.Pi1Cert.Examples

/-- TBE-OP-10020 has a positive answer. -/
theorem curated100Frontier10020 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10020 :=
  ⟨fppCircleElevenCode.Space, inferInstance, fppCircleEleven_fixedPointProperty,
    inferInstance, fppCircleEleven_not_simplyConnected⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp10020
