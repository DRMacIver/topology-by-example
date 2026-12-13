/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.OtherProperties
public import TopologyByExample.Spaces.OpenProblemFrontierSpaces
public import TopologyByExample.Operators.Sum

/-!
# TBE-OP-5297: a regular, first countable, disconnected space that is not completely regular

We prove that there is a regular, first countable space that is neither completely regular nor
connected. The witness is the sum `X ⊕ X` of two copies of the deleted rational Bernstein–Niemytzki
corkscrew `X` (`DeletedRatNiemytzkiCorkscrew`), which is regular, first countable and not completely
regular. Regularity and first countability pass to a finite sum, complete regularity passes from the
sum back to the summand embedded in it, and a sum of two nonempty spaces is never connected. A short
argument; not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5297

open TopologyByExample TopologyByExample.OpenProblems TopologyByExample.OpenProblems.FrontierMined
open TopologyByExample.OpenProblemFrontierSpaces

/-- TBE-OP-5297 holds: the sum of two copies of the deleted rational Bernstein–Niemytzki corkscrew
is regular, first countable, disconnected and not completely regular. -/
theorem proved :
    OtherPropertiesRowMUA4x176RegularAndNotCompletelyRegularAndNotConnectedAnH6E1D19 := by
  have hcr := deletedRatNiemytzkiCorkscrew_not_completelyRegular
  have : Nonempty DeletedRatNiemytzkiCorkscrew := by
    by_contra h
    exact hcr ⟨fun x ↦ (not_nonempty_iff.1 h).elim x⟩
  have := deletedRatNiemytzkiCorkscrew_firstCountable
  exact ⟨DeletedRatNiemytzkiCorkscrew ⊕ DeletedRatNiemytzkiCorkscrew, inferInstance,
    fun h ↦ hcr (completelyRegularSpace_sum_iff.1 h).1, not_preconnectedSpace_sum, inferInstance,
    inferInstance⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5297
