/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

import TopologyByExample.Spaces.NarrowPExamples
public import TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups2

/-!
# An obstruction to embedding regular P-spaces in ℝ-factorizable P-groups

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

namespace TopologyByExample.OpenProblems.Solutions

open ArhangelskiiTkachenkoGroups2

/-- TBE-OP-3240. The P-space of countable ranked supports cannot
even inject continuously into a Hausdorff ℝ-factorizable P-group. -/
theorem narrowP3240 : ¬ EveryRegularPSpaceClosedInRFactorizablePGroup := by
  intro h
  have : T35Space (RankedP.Space Unit .countable) := RankedP.tychonoff
  obtain ⟨G, _, _, e, _, _, hp, hg, he⟩ := h (RankedP.Space Unit .countable)
    inferInstance inferInstance (fun U ↦ PSpace.isOpen_iInter U)
  have : PSpace G := by
    constructor
    intro s hs
    obtain ⟨U, hu, rfl⟩ := hs.eq_iInter_nat
    exact hp U hu
  exact NarrowP.ranked Unit .countable hg he.continuous he.injective

end TopologyByExample.OpenProblems.Solutions
