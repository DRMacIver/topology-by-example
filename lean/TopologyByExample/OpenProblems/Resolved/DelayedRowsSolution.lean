/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.DelayedRowsPowers
public import TopologyByExample.OpenProblems.RecentProgress3Part2

/-!
# The CH form of the counterexample to TBE-OP-2265

Delayed tests replace diamond guesses in the construction of the
counterexample to the countable-power question.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

namespace TopologyByExample.OpenProblems.Resolved.DelayedRows

/-- The countable-power counterexample can already be built under CH. -/
theorem counterexample (h : Cardinal.continuum.{0} = Cardinal.aleph 1) :
    ¬ RecentProgress3Part2.SoukupSzeptyckiRegularCountablePowerHLindelofIsDSpace := by
  obtain ⟨C⟩ := TopologyByExample.DelayedRows.Construction.exists_of_ch h
  have := C.power ℕ
  exact fun H ↦ C.not_vanDouwenDSpace (H C.Space inferInstance inferInstance fun S ↦
    isLindelof_iff_lindelofSpace.mp (HereditarilyLindelofSpace.isLindelof S))

end TopologyByExample.OpenProblems.Resolved.DelayedRows
