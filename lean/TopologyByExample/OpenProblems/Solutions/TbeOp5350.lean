/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.OtherProperties
public import TopologyByExample.OpenProblems.Solutions.Sweep29E2Sums
public import TopologyByExample.Spaces.BernsteinPlane
public import TopologyByExample.Spaces.BernsteinConnectedSet
public import TopologyByExample.Theorems.Disconnectedness
public import TopologyByExample.Theorems.PolishSpacesCore
public import TopologyByExample.Spaces.ButterflySpace
public import TopologyByExample.Theorems.Separation
public import TopologyByExample.Spaces.SimpleProducts

/-!
# TBE-OP-5350: a disconnected space realising an open row, as a sum of three spaces

We prove that there is a space that is not completely regular, normal, not completely normal, not
connected, locally connected, not locally path connected, not second countable, separable, Lindelöf,
not σ-compact. The witness is the sum of Bernstein's connected set `BernsteinPlane.carrier` in the
plane, the butterfly space `Butterfly` and the Sierpiński square `Prop × Prop`. Each of them is
normal, locally connected, separable and Lindelöf, and a finite sum has each of these properties
when every summand has it. Each forbidden property fails for some summand, and so for the sum, since
each of these properties passes from a sum to its summands: the Sierpiński square is neither
completely regular nor completely normal, Bernstein's connected set is neither locally path
connected nor σ-compact and the butterfly space is not second countable. A sum of two nonempty
spaces is not connected. A short argument from properties proved in the library; not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5350

open TopologyByExample TopologyByExample.OpenProblems TopologyByExample.OpenProblems.FrontierMined

/-- TBE-OP-5350 holds: the sum of Bernstein's connected set, the butterfly space and the Sierpiński
square realises the row. -/
theorem proved :
    OtherPropertiesRowMUA10x239NotCompletelyRegularAndNormalAndNotCompletelyNH0391EA := by
  have := BernsteinPlane.locallyConnectedSpace
  have := BernsteinPlane.not_sigmaCompactSpace
  have := BernsteinPlane.not_weakly_locally_compact
  have : ¬LocallyPathConnectedSpace BernsteinPlane.carrier := fun _ ↦ by
    have := BernsteinPlane.totally_path_disconnected
    have := TotallyPathDisconnectedSpace.discreteTopology (X := BernsteinPlane.carrier)
    exact BernsteinPlane.not_sigmaCompactSpace PolishSpaces.scattered_secondCountable_sigmaCompact
  have := Butterfly.not_secondCountableTopology
  have : PerfectlyNormalSpace Butterfly :=
    perfectlyNormalSpace_of_regularSpace_of_hereditarilyLindelofSpace
  have := Butterfly.not_weaklyLocallyCompactSpace
  have := Sierpinski.locallyPathConnectedSpace
  have := Solutions.Sweep29E2Sums.square_normalSpace
  have := SierpinskiSquare.not_completelyNormalSpace
  have := Solutions.Sweep29E2Sums.square_not_t1Space
  have := Solutions.Sweep29E2Sums.square_not_regularSpace
  have : ¬T2Space (Prop × Prop) := fun _ ↦
    Solutions.Sweep29E2Sums.square_not_t1Space inferInstance
  have : ¬CompletelyRegularSpace (Prop × Prop) := fun _ ↦
    Solutions.Sweep29E2Sums.square_not_regularSpace inferInstance
  refine ⟨BernsteinPlane.carrier ⊕ (Butterfly ⊕ (Prop × Prop)), inferInstance, ?_⟩
  sumWitnessTac

end TopologyByExample.OpenProblems.Solutions.TbeOp5350
