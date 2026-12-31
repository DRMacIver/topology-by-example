/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.MeasuredModel.Coded
public import TopologyByExample.Forcing.TestSystems.Basic

/-!
# Preservation of points at specified lengths

To preserve a covering by nowhere dense sets it suffices to use one fixed sequence
of lengths. The iteration for Borel's conjecture uses every sequence of lengths.

This file was written by Claude (Anthropic's AI model) and Codex (OpenAI's AI model) working
under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.RandomPoint

open TransitiveModel PartitionForcing PartitionTight PPointLimit RandomGuess MeasuredModel

/-- The parameter for the one-step property for all points. -/
@[expose] noncomputable def lineParam : ZFSet.{u} :=
  ZFSet.pair (ZFSet.pair codedIndices primSet) PointKept.inclusions

/-- The one-step property for all points at a given sequence of lengths. -/
@[expose] def StepsFor (k : ℕ → ℕ) (N : CTM.{u}) (Q : ForcingPoset N.carrier) : Prop :=
  ∀ l ∈ N.carrier, IsRegularCardinalIn N.carrier l → aleph1In N.carrier ∈ l →
    ∀ y : ℕ → Bool, {i | y i = true} ∈ reals N.carrier →
      OneStepR N (PointKept.pointSystem y) (PointKept.rates k) Q
        (ZFSet.pair lineParam (heredCardLtIn N.carrier l))

/-- The constant part of the parameter belongs to every model. -/
theorem lineParam_mem {V : Set ZFSet.{u}} [TransitiveModel V] : lineParam.{u} ∈ V :=
  pair_mem (pair_mem codedIndices_mem primSet_mem) PointKept.inclusions_mem

/-- The one-step property for all points and all sequences of lengths. -/
@[expose] def StageSteps (N : CTM.{u}) (Q : ForcingPoset N.carrier) : Prop :=
  ∀ k, StepsFor k N Q

end TopologyByExample.Forcing.RandomPoint
