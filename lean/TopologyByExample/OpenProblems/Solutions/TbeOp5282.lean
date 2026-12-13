/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.OtherProperties
public import TopologyByExample.OpenProblems.Solutions.Sweep29E2Sums
public import TopologyByExample.Spaces.SimpleProducts
public import TopologyByExample.Spaces.ButterflySpace
public import TopologyByExample.Theorems.Separation
public import TopologyByExample.Spaces.IrrationalCoordinateProperties

/-!
# TBE-OP-5282: a disconnected space realising an open row, as a sum of three spaces

We prove that there is a space that is not regular, normal, not completely normal, not connected,
locally path connected, first countable, not second countable, Lindelöf, not σ-compact. The witness
is the sum of the Sierpiński square `Prop × Prop`, the butterfly space `Butterfly` and the
irrational coordinate plane `IrrationalCoordinatePlane`. Each of them is normal, locally path
connected, first countable and Lindelöf, and a finite sum has each of these properties when every
summand has it. Each forbidden property fails for some summand, and so for the sum, since each of
these properties passes from a sum to its summands: the Sierpiński square is neither regular nor
completely normal, the butterfly space is not second countable and the irrational coordinate plane
is not σ-compact. A sum of two nonempty spaces is not connected. A short argument from properties
proved in the library; not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5282

open TopologyByExample TopologyByExample.OpenProblems TopologyByExample.OpenProblems.FrontierMined

/-- TBE-OP-5282 holds: the sum of the Sierpiński square, the butterfly space and the irrational
coordinate plane realises the row. -/
theorem proved :
    OtherPropertiesRowMUA9x160NotRegularAndNormalAndNotCompletelyNormalAndNotHEAE1E6 := by
  have := Sierpinski.locallyPathConnectedSpace
  have := Solutions.Sweep29E2Sums.square_normalSpace
  have := SierpinskiSquare.not_completelyNormalSpace
  have := Solutions.Sweep29E2Sums.square_not_t1Space
  have := Solutions.Sweep29E2Sums.square_not_regularSpace
  have : ¬T2Space (Prop × Prop) := fun _ ↦
    Solutions.Sweep29E2Sums.square_not_t1Space inferInstance
  have : ¬CompletelyRegularSpace (Prop × Prop) := fun _ ↦
    Solutions.Sweep29E2Sums.square_not_regularSpace inferInstance
  have := Butterfly.not_secondCountableTopology
  have : PerfectlyNormalSpace Butterfly :=
    perfectlyNormalSpace_of_regularSpace_of_hereditarilyLindelofSpace
  have := Butterfly.not_weaklyLocallyCompactSpace
  have := IrrationalCoordinatePlane.not_sigmaCompactSpace
  refine ⟨(Prop × Prop) ⊕ (Butterfly ⊕ IrrationalCoordinatePlane), inferInstance, ?_⟩
  sumWitnessTac

end TopologyByExample.OpenProblems.Solutions.TbeOp5282
