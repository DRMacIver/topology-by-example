/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.TorontoImplications
public import TopologyByExample.Theorems.TorontoTraces

/-!
# The GCH side of two Toronto implications

Apply the neighbourhood trace theorems to the two universal statements.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

namespace TopologyByExample.OpenProblems.TorontoImplications

/-- Under GCH all Toronto spaces are cozero complemented. -/
theorem cozero_of_gch (h : Cardinals.GCH.{0}) : cozero :=
  fun X t hp ↦ @TorontoTraces.cozero X t hp h

/-- Under GCH all Toronto spaces are strongly zero-dimensional. -/
theorem strongZero_of_gch (h : Cardinals.GCH.{0}) : strongZero :=
  fun X t hp ↦ @TorontoTraces.strong X t hp h

end TopologyByExample.OpenProblems.TorontoImplications
