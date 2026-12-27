/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.IncidentTwinCounterexample
public import TopologyByExample.OpenProblems.RecentProgress3Part2

/-!
# A negative answer to TBE-OP-1845

Jointly continuous separators need not exist continuously in the
uniform norm on bounded functions.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.OpenProblems.Resolved.IncidentTwinSolution

open IncidentTwins RecentProgress3Part2

/-- Weak continuous Urysohn separation does not imply continuous Urysohn separation. -/
theorem op1845 : ¬GruenhageZenorWeaklyContinuouslyUrysohnIsContinuouslyUrysohn :=
  fun h ↦ counterexample.2 (h universal.Space counterexample.1)

end TopologyByExample.OpenProblems.Resolved.IncidentTwinSolution
