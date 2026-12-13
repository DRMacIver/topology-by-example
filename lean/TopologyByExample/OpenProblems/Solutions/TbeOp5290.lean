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
public import TopologyByExample.Spaces.ConeLexicographicSquare

/-!
# TBE-OP-5290: a disconnected space realising an open row, as a sum of three spaces

We prove that there is a space that is $T_0$, not $T_1$, normal, not completely normal, not
connected, locally connected, not locally path connected, not second countable, Lindelöf, not
σ-compact. The witness is the sum of Bernstein's connected set `BernsteinPlane.carrier` in the
plane, the cone over the lexicographic square `ConeLexicographicSquare` and the Sierpiński space
`Prop`. Each of them is $T_0$, normal, locally connected and Lindelöf, and a finite sum has each of
these properties when every summand has it. Each forbidden property fails for some summand, and so
for the sum, since each of these properties passes from a sum to its summands: the Sierpiński space
is not $T_1$, the cone over the lexicographic square is neither completely normal nor second
countable and Bernstein's connected set is neither locally path connected nor σ-compact. A sum of
two nonempty spaces is not connected. A short argument from properties proved in the library; not
claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5290

open TopologyByExample TopologyByExample.OpenProblems TopologyByExample.OpenProblems.FrontierMined

/-- TBE-OP-5290 holds: the sum of Bernstein's connected set, the cone over the lexicographic square
and the Sierpiński space realises the row. -/
theorem proved :
    OtherPropertiesRowMUA10x168T0AndNotT1AndNormalAndNotCompletelyNormalAndNoH1630CC := by
  have := BernsteinPlane.locallyConnectedSpace
  have := BernsteinPlane.not_sigmaCompactSpace
  have := BernsteinPlane.not_weakly_locally_compact
  have : ¬LocallyPathConnectedSpace BernsteinPlane.carrier := fun _ ↦ by
    have := BernsteinPlane.totally_path_disconnected
    have := TotallyPathDisconnectedSpace.discreteTopology (X := BernsteinPlane.carrier)
    exact BernsteinPlane.not_sigmaCompactSpace PolishSpaces.scattered_secondCountable_sigmaCompact
  have := ConeLexicographicSquare.not_locallyPathConnectedSpace
  have := ConeLexicographicSquare.not_separableSpace
  have := ConeLexicographicSquare.not_secondCountableTopology
  have := ConeLexicographicSquare.not_completelyNormalSpace
  have := Sierpinski.locallyPathConnectedSpace
  have := Sierpinski.not_t1Space
  have := Sierpinski.not_t2Space
  have := Solutions.Sweep29E2Sums.not_regularSpace
  have : ¬CompletelyRegularSpace Prop := fun _ ↦
    Solutions.Sweep29E2Sums.not_regularSpace inferInstance
  refine ⟨BernsteinPlane.carrier ⊕ (ConeLexicographicSquare ⊕ Prop), inferInstance, ?_⟩
  sumWitnessTac

end TopologyByExample.OpenProblems.Solutions.TbeOp5290
