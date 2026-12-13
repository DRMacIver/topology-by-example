/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.OtherProperties
public import TopologyByExample.OpenProblems.Solutions.Sweep29E1Witnesses
public import TopologyByExample.Theorems.SeqCompactProduct

/-!
# TBE-OP-5156: a regular countably compact space, not completely regular or totally disconnected

We prove that some space is regular and countably compact but neither completely regular nor totally
disconnected. The witness is the product of the sequentially compact Tychonoff corkscrew with the
unit interval. Regularity and sequential compactness (hence countable compactness) pass to the
product; complete regularity of the product would pass back to the corkscrew, which is not
completely regular; and the unit interval is a connected nondegenerate factor, so the product is not
totally disconnected. A short argument; not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5156

open TopologyByExample TopologyByExample.OpenProblems TopologyByExample.OpenProblems.FrontierMined
open TopologyByExample.OpenProblemFrontierSpaces TopologyByExample.OpenProblems.Solutions.Sweep29E1

/-- TBE-OP-5156 holds: the product of the sequentially compact Tychonoff corkscrew with the unit
interval is regular and countably compact but neither completely regular nor totally
disconnected. -/
theorem proved :
    OtherPropertiesRowMUA4x008RegularAndNotCompletelyRegularAndNotTotallyDiscHC1AD5B := by
  have := seqCompactTychonoffCorkscrew_nonempty
  have := seqCompactTychonoffCorkscrew_seqCompact
  have := seqCompactTychonoffCorkscrew_regular
  refine ⟨SeqCompactTychonoffCorkscrew × unitInterval, inferInstance, fun h ↦ ?_, inferInstance,
    inferInstance, fun h ↦ ?_⟩
  · exact seqCompactTychonoffCorkscrew_not_completelyRegular
      (completelyRegularSpace_prod_iff.1 h).1
  · exact unitInterval_not_totallyDisconnectedSpace
      (totallyDisconnectedSpace_of_prod_right (X := SeqCompactTychonoffCorkscrew))

end TopologyByExample.OpenProblems.Solutions.TbeOp5156
