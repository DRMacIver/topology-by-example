/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.FrontierMined
public import TopologyByExample.OpenProblems.Solutions.TbeOp5641

/-!
# TBE-OP-5642: K-modified Hewitt corkscrew is not second countable

From TBE-OP-5641, `range TbeOp5641.axisSample` is an uncountable subset of
`KModifiedHewittCorkscrew.Space` all of whose subsets are closed. Hence the space is not Lindelöf
(`countable_of_forall_isClosed`), and in particular not second countable. This is a short argument;
not claimed as new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5642

open TopologyByExample TopologyByExample.OpenProblems
open TopologyByExample.OpenProblems.Solutions.Sweep30BCompactness

/-- `KModifiedHewittCorkscrew.Space` is not Lindelöf. -/
theorem not_lindelofSpace : ¬LindelofSpace KModifiedHewittCorkscrew.Space := by
  intro _
  have hcount : (range TbeOp5641.axisSample).Countable :=
    countable_of_forall_isClosed fun _ hT ↦ TbeOp5641.isClosed_of_subset_range_axisSample hT
  have : Countable (range TbeOp5641.axisSample) := hcount.to_subtype
  have hR : Countable ℝ := Function.Injective.countable
    (f := fun r : ℝ ↦ (⟨TbeOp5641.axisSample r, mem_range_self r⟩ : range TbeOp5641.axisSample))
    fun _ _ h ↦ TbeOp5641.axisSample_injective (congrArg Subtype.val h)
  exact (not_le_of_gt Cardinal.aleph0_lt_continuum)
    (Cardinal.mk_real ▸ Cardinal.mk_le_aleph0 (α := ℝ))

/-- TBE-OP-5642: `KModifiedHewittCorkscrew.Space` is not second countable. -/
theorem disproved : ¬ FrontierMined.PartialMatchKModifiedHewittCorkscrewHasSecondCountable := by
  intro h
  have : SecondCountableTopology KModifiedHewittCorkscrew.Space := h
  exact not_lindelofSpace inferInstance

end TopologyByExample.OpenProblems.Solutions.TbeOp5642
