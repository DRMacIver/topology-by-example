/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.SplittingLimit.Principle
public import TopologyByExample.OpenProblems.Resolved.UniverseProperties.Definitions
import TopologyByExample.Forcing.SplittingLimit.Bridge
import TopologyByExample.OpenProblems.Resolved.UniverseProperties.FanGuessingRules
import TopologyByExample.OpenProblems.Resolved.UniverseProperties.Translations

/-!
# A capturing compactum refutes sequential compactness

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

namespace TopologyByExample.UniverseProperty

open OpenProblems.FanGuessing

/-- Capturing yields a completely normal compactum which is not sequentially compact. -/
theorem not_B_of_capturing (h : Forcing.CapturingIn (Set.univ : Set ZFSet.{0})) : ¬B :=
  fun hB ↦ B_iff_catalogue.mp hB (op1343_of_capturing h.capturingPrinciple)

end TopologyByExample.UniverseProperty
