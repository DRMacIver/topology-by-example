/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.LocalCountability
import Mathlib.Tactic.TypeStar

/-!
# Countable neighbourhoods with a countable base

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open TopologicalSpace

namespace TopologyByExample.LocallySecondCountableSpace

/-- Countably many countable neighbourhood bases suffice on each countable neighbourhood. -/
theorem of_locallyCountable {X : Type*} [TopologicalSpace X]
    [LocallyCountableSpace X] [FirstCountableTopology X] : LocallySecondCountableSpace X := by
  constructor
  intro x
  obtain ⟨S, hs, hc⟩ := LocallyCountableSpace.out x
  have := hc.to_subtype
  exact ⟨S, hs, inferInstance⟩

end TopologyByExample.LocallySecondCountableSpace
