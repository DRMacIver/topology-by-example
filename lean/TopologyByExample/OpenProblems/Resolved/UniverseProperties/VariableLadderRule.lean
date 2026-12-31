/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.VariableLadders.Edges
public import TopologyByExample.OpenProblems.Resolved.UniverseProperties.Definitions
import TopologyByExample.Forcing.VariableLadders.Bridge

/-!
# A weighted ladder system refutes collectionwise Hausdorff separation

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

namespace TopologyByExample.UniverseProperty

/-- Separating each binary cut need not give a simultaneous separation. -/
theorem not_F_of_variableLadders
    (h : Forcing.VariableLadders.WitnessIn (Set.univ : Set ZFSet.{0})) : ¬F :=
  h.not_cwh

end TopologyByExample.UniverseProperty
