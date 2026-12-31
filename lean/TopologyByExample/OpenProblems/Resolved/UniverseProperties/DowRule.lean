/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.UniverseProperties.Definitions
public import TopologyByExample.Theorems.DowCompacta.Space
import TopologyByExample.Crosswalk.AssertDecl

/-!
# The compact neighbourhood obstruction to sequentiality

The distinguished point is a closure point of the ordinary points.
No sequence of ordinary points converges to it.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

namespace TopologyByExample.UniverseRules

open UniverseProperty

/-- The compact neighbourhood system gives a countably tight counterexample. -/
theorem DW_imp_not_A (h : DowCompacta.Principle) : ¬A := by
  obtain ⟨Y, _, hc, ht, hct, hn⟩ := h.counterexample
  exact fun ha ↦ hn (ha Y hc ht hct)

assert_standard_axioms DW_imp_not_A

end TopologyByExample.UniverseRules
