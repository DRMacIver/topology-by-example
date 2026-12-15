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
public import TopologyByExample.Spaces.CompactUncountableStar
public import TopologyByExample.Theorems.CompactHausdorffExamples
public import TopologyByExample.Theorems.CountableChainCondition
public import TopologyByExample.Theorems.ArcConnectedness

/-!
# TBE-OP-5342: a disconnected space realising an open row, as a sum of three spaces

We prove that there is a space that is $T_0$, not Hausdorff, completely normal, not connected,
locally connected, not locally path connected, not first countable, Lindelöf, not weakly locally
compact. The witness is the sum of Bernstein's connected set `BernsteinPlane.carrier` in the plane,
the compact uncountable star `CompactUncountableStar` and the Sierpiński space `Prop`. Each of them
is $T_0$, completely normal, locally connected and Lindelöf, and a finite sum has each of these
properties when every summand has it. Each forbidden property fails for some summand, and so for the
sum, since each of these properties passes from a sum to its summands: the Sierpiński space is not
Hausdorff, Bernstein's connected set is neither locally path connected nor weakly locally compact
and the compact uncountable star is not first countable. A sum of two nonempty spaces is not
connected. A short argument from properties proved in the library; not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5342

open TopologyByExample TopologyByExample.OpenProblems TopologyByExample.OpenProblems.FrontierMined

/-- TBE-OP-5342 holds: the sum of Bernstein's connected set, the compact uncountable star and the
Sierpiński space realises the row. -/
theorem proved :
    OtherPropertiesRowMUA9x228T0AndNotT2AndCompletelyNormalAndNotConnectedAndHF78155 := by
  have := BernsteinPlane.locallyConnectedSpace
  have := BernsteinPlane.not_sigmaCompactSpace
  have := BernsteinPlane.not_weakly_locally_compact
  have : ¬LocallyPathConnectedSpace BernsteinPlane.carrier := fun _ ↦ by
    have := BernsteinPlane.totally_path_disconnected
    have := TotallyPathDisconnectedSpace.discreteTopology (X := BernsteinPlane.carrier)
    exact BernsteinPlane.not_sigmaCompactSpace PolishSpaces.scattered_secondCountable_sigmaCompact
  have := CompactUncountableStar.locallyInjectivelyPathConnectedSpace
  have := CompactUncountableStar.completelyNormalSpace
  have := CompactHausdorff.compactUncountableStar_not_firstCountable
  have : ¬TopologicalSpace.SeparableSpace CompactUncountableStar := fun _ ↦
    CompactHausdorff.compactUncountableStar_not_ccc countableChainCondition_of_separableSpace
  have := Sierpinski.locallyPathConnectedSpace
  have := Sierpinski.not_t1Space
  have := Sierpinski.not_t2Space
  have := Solutions.Sweep29E2Sums.not_regularSpace
  have : ¬CompletelyRegularSpace Prop := fun _ ↦
    Solutions.Sweep29E2Sums.not_regularSpace inferInstance
  refine ⟨BernsteinPlane.carrier ⊕ (CompactUncountableStar ⊕ Prop), inferInstance, ?_⟩
  sumWitnessTac

end TopologyByExample.OpenProblems.Solutions.TbeOp5342
