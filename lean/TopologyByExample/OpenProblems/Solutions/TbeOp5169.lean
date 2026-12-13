/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.OtherProperties
public import TopologyByExample.OpenProblems.Solutions.Sweep29E1Witnesses

/-!
# TBE-OP-5169: a first countable regular space, neither completely regular nor totally separated

We prove that some space is first countable and regular but neither completely regular nor totally
separated. The witness is the product of the deleted rational Bernstein–Niemytzki corkscrew
`DeletedRatNiemytzkiCorkscrew`, which the library shows is first countable, regular and not
completely regular, with `ℝ`. First countability and regularity pass to the product, complete
regularity of the product would pass back to the corkscrew, and total separation of the product
would pass to its factor `ℝ`, which is connected. A short argument; not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5169

open TopologyByExample TopologyByExample.OpenProblems TopologyByExample.OpenProblems.FrontierMined
open TopologyByExample.OpenProblemFrontierSpaces TopologyByExample.OpenProblems.Solutions.Sweep29E1

/-- TBE-OP-5169 holds: the product of the deleted rational Bernstein–Niemytzki corkscrew with `ℝ` is
first countable and regular but neither completely regular nor totally separated. -/
theorem proved :
    OtherPropertiesRowMUA4x024RegularAndNotCompletelyRegularAndNotTotallySepaHD2C607 := by
  have := deletedRatNiemytzkiCorkscrew_nonempty
  have := deletedRatNiemytzkiCorkscrew_firstCountable
  refine ⟨DeletedRatNiemytzkiCorkscrew × ℝ, inferInstance, fun h ↦
    deletedRatNiemytzkiCorkscrew_not_completelyRegular (completelyRegularSpace_prod_iff.1 h).1,
    inferInstance, inferInstance, fun h ↦ real_not_totallyDisconnectedSpace ?_⟩
  have := totallySeparatedSpace_of_prod_right (X := DeletedRatNiemytzkiCorkscrew) (Y := ℝ)
  infer_instance

end TopologyByExample.OpenProblems.Solutions.TbeOp5169
