/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.OtherProperties
public import TopologyByExample.Spaces.OpenProblemFrontierSpaces
public import TopologyByExample.Operators.Sum
public import TopologyByExample.Theorems.Compactness

/-!
# TBE-OP-5294: a regular, countably compact, disconnected space that is not completely regular

We prove that there is a regular, countably compact space that is neither completely regular nor
connected. The witness is the sum `X ⊕ X` of two copies of the sequentially compact Tychonoff
corkscrew `X` (`SeqCompactTychonoffCorkscrew`), which is regular, sequentially compact (hence
countably compact) and not completely regular. Regularity and countable compactness pass to a finite
sum, complete regularity passes from the sum back to the summand embedded in it, and a sum of two
nonempty spaces is never connected. A short argument; not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5294

open TopologyByExample TopologyByExample.OpenProblems TopologyByExample.OpenProblems.FrontierMined
open TopologyByExample.OpenProblemFrontierSpaces

/-- TBE-OP-5294 holds: the sum of two copies of the sequentially compact Tychonoff corkscrew is
regular, countably compact, disconnected and not completely regular. -/
theorem proved :
    OtherPropertiesRowMUA4x172RegularAndNotCompletelyRegularAndNotConnectedAnHAC2248 := by
  have hcr := seqCompactTychonoffCorkscrew_not_completelyRegular
  have : Nonempty SeqCompactTychonoffCorkscrew := by
    by_contra h
    exact hcr ⟨fun x ↦ (not_nonempty_iff.1 h).elim x⟩
  have := seqCompactTychonoffCorkscrew_regular
  have := seqCompactTychonoffCorkscrew_seqCompact
  exact ⟨SeqCompactTychonoffCorkscrew ⊕ SeqCompactTychonoffCorkscrew, inferInstance,
    fun h ↦ hcr (completelyRegularSpace_sum_iff.1 h).1, not_preconnectedSpace_sum,
    countablyCompactSpace_sum_iff.2 ⟨inferInstance, inferInstance⟩, inferInstance⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5294
