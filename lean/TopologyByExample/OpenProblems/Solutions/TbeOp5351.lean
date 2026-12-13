/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.OtherProperties
public import TopologyByExample.OpenProblems.Solutions.Sweep29E2Sums
public import TopologyByExample.Spaces.FranklinRajagopalanInitial
public import TopologyByExample.Theorems.LocallyConnectedZeroDimensional
public import TopologyByExample.Spaces.BernsteinPlane
public import TopologyByExample.Spaces.BernsteinConnectedSet
public import TopologyByExample.Theorems.Disconnectedness
public import TopologyByExample.Theorems.PolishSpacesCore
public import TopologyByExample.Spaces.SimpleProducts

/-!
# TBE-OP-5351: a disconnected space realising an open row, as a sum of three spaces

We prove that there is a space that is $T_0$, not Hausdorff, normal, not completely normal, not path
connected, not locally connected, first countable, separable, not Lindelöf, not weakly locally
compact. The witness is the sum of the initial Franklin–Rajagopalan space
`FranklinRajagopalanInitial`, Bernstein's connected set `BernsteinPlane.carrier` in the plane and
the Sierpiński square `Prop × Prop`. Each of them is $T_0$, normal, first countable and separable,
and a finite sum has each of these properties when every summand has it. Each forbidden property
fails for some summand, and so for the sum, since each of these properties passes from a sum to its
summands: the Sierpiński square is neither Hausdorff nor completely normal, the initial
Franklin–Rajagopalan space is neither locally connected nor Lindelöf and Bernstein's connected set
is not weakly locally compact. A sum of two nonempty spaces is not path connected. A short argument
from properties proved in the library; not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5351

open TopologyByExample TopologyByExample.OpenProblems TopologyByExample.OpenProblems.FrontierMined

/-- TBE-OP-5351 holds: the sum of the initial Franklin–Rajagopalan space, Bernstein's connected set
and the Sierpiński square realises the row. -/
theorem proved :
    OtherPropertiesRowMUA10x240T0AndNotT2AndNormalAndNotCompletelyNormalAndNoHB9B0C7 := by
  have := FranklinRajagopalanInitial.not_lindelofSpace
  have : Nonempty FranklinRajagopalanInitial := by
    by_contra h
    have := not_nonempty_iff.1 h
    exact FranklinRajagopalanInitial.not_lindelofSpace inferInstance
  have : ¬LocallyConnectedSpace FranklinRajagopalanInitial := fun _ ↦
    FranklinRajagopalanInitial.not_perfectlyNormalSpace
      perfectlyNormalSpace_of_locallyConnected_zeroDimensional
  have := BernsteinPlane.locallyConnectedSpace
  have := BernsteinPlane.not_sigmaCompactSpace
  have := BernsteinPlane.not_weakly_locally_compact
  have : ¬LocallyPathConnectedSpace BernsteinPlane.carrier := fun _ ↦ by
    have := BernsteinPlane.totally_path_disconnected
    have := TotallyPathDisconnectedSpace.discreteTopology (X := BernsteinPlane.carrier)
    exact BernsteinPlane.not_sigmaCompactSpace PolishSpaces.scattered_secondCountable_sigmaCompact
  have := Sierpinski.locallyPathConnectedSpace
  have := Solutions.Sweep29E2Sums.square_normalSpace
  have := SierpinskiSquare.not_completelyNormalSpace
  have := Solutions.Sweep29E2Sums.square_not_t1Space
  have := Solutions.Sweep29E2Sums.square_not_regularSpace
  have : ¬T2Space (Prop × Prop) := fun _ ↦
    Solutions.Sweep29E2Sums.square_not_t1Space inferInstance
  have : ¬CompletelyRegularSpace (Prop × Prop) := fun _ ↦
    Solutions.Sweep29E2Sums.square_not_regularSpace inferInstance
  refine ⟨FranklinRajagopalanInitial ⊕ (BernsteinPlane.carrier ⊕ (Prop × Prop)), inferInstance, ?_⟩
  sumWitnessTac

end TopologyByExample.OpenProblems.Solutions.TbeOp5351
