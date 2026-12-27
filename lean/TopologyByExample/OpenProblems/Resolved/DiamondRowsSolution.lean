/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.DiamondRowsPowers
public import TopologyByExample.OpenProblems.RecentProgress3Part2

/-!
# The negative consistency direction of TBE-OP-2265

Jensen's diamond principle gives a regular subspace of the binary
cube whose countable power is hereditarily Lindelöf although the
space is not a D-space. This establishes the conclusion announced
under diamond in Tsaban, arXiv:2609.08039v2, Theorem 4.1, about
hereditary Lindelöfness of the power and failure of the D-property.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

namespace TopologyByExample.OpenProblems.Resolved.DiamondRows

/-- Under diamond there is a regular counterexample to the universal
assertion about hereditarily Lindelöf countable powers. -/
theorem counterexample (h : OrdinalCombinatorics.Diamond) :
    ¬ RecentProgress3Part2.SoukupSzeptyckiRegularCountablePowerHLindelofIsDSpace := by
  obtain ⟨C⟩ := TopologyByExample.DiamondRows.Construction.exists_of_diamond h
  have := C.power ℕ
  exact fun H ↦ C.not_vanDouwenDSpace (H C.Space inferInstance inferInstance fun S ↦
    isLindelof_iff_lindelofSpace.mp (HereditarilyLindelofSpace.isLindelof S))

end TopologyByExample.OpenProblems.Resolved.DiamondRows
