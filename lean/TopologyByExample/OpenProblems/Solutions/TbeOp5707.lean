/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.NamedRS
public import TopologyByExample.Spaces.RealDirectSum

/-!
# TBE-OP-5707: the countable direct sum of real lines is not countably compact

We prove `¬ FrontierMined.PartialMatchRealDirectSumHasCountablyCompact`: the direct sum `ℝ^(∞)`
of countably many real lines, with the inductive-limit topology, is not countably compact. The
first coordinate is a continuous map onto `ℝ`; a continuous image of a countably compact space
is countably compact, and a countably compact subset of the (hereditarily Lindelöf) real line is
compact, but `ℝ` is not compact. A short argument; not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5707

open TopologyByExample TopologyByExample.OpenProblems

/-- TBE-OP-5707 fails: the countable direct sum of real lines maps continuously onto `ℝ` by its
first coordinate, so it is not countably compact. -/
theorem disproved : ¬ FrontierMined.PartialMatchRealDirectSumHasCountablyCompact := by
  intro h
  have hc : IsCountablyCompact ((fun x : RealDirectSum ↦ x 0) '' Set.univ) :=
    h.isCountablyCompact_univ.image (RealDirectSum.continuous_eval 0)
  have hsurj : (fun x : RealDirectSum ↦ x 0) '' Set.univ = Set.univ := by
    refine Set.eq_univ_of_forall fun r ↦ ⟨RealDirectSum.single 0 r, trivial, ?_⟩
    simp [RealDirectSum.single_apply]
  rw [hsurj] at hc
  exact noncompact_univ ℝ hc.isCompact

end TopologyByExample.OpenProblems.Solutions.TbeOp5707
