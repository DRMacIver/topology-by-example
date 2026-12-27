/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ChainCountableCuts
public import TopologyByExample.Spaces.HomeomorphismGroupSpaces
import Mathlib.Tactic.TypeStar

/-!
# Opens in the right order topology of the integers

Integer upper sets already form a countable family.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Topology TopologicalSpace Cardinal

namespace TopologyByExample.RightOrderIntegers

/-- The right order topology of the integers is countable. -/
theorem countablyManyOpenSets : CountablyManyOpenSets RightOrderIntegers := by
  rw [CountablyManyOpenSets, ← mk_le_aleph0_iff, Cardinals.mk_opens,
    le_aleph0_iff_set_countable]
  apply countable_upperSets_int.mono
  intro U hU
  exact Topology.IsUpper.isUpperSet_of_isOpen (α := RightOrderIntegers) (s := U) hU

end TopologyByExample.RightOrderIntegers
