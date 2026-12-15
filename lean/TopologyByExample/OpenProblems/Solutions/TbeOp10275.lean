/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard07
public import TopologyByExample.Wip.FiniteT0FullFPPModelsCircle

/-!
# An Alexandrov-discrete non-simply-connected space with the fixed-point property (TBE-OP-10275)

The eleven-point finite `T₀` model of the circle `fppCircleElevenCode.Space` has the fixed-point
property and is not simply connected; being finite, it is Alexandrov-discrete.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp10275

open TopologyByExample.FinitePoset.MapSearch.FPPModels
open TopologyByExample.FinitePoset.Pi1Cert.Examples

/-- TBE-OP-10275: the eleven-point model of the circle is Alexandrov and has the fixed-point
property, but is not simply connected. -/
theorem curated100Frontier10275 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10275 :=
  ⟨fppCircleElevenCode.Space, inferInstance, inferInstance, fppCircleEleven_fixedPointProperty,
    fppCircleEleven_not_simplyConnected⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp10275
