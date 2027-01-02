/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cardinals.FiniteSubsetOperations
public import TopologyByExample.Forcing.Model.FunctionValues

/-!
# Multiple choice inside a model

A multiple choice function assigns each member of a family a nonempty
finite subset. The equivalence with the membership-language definition
and the consequences of this axiom are in `Logic.MultipleChoice`.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel

variable {M : Set ZFSet.{u}} [TransitiveZF M]

/-- Multiple choice for one family of nonempty sets. -/
def MultipleChoiceOn (M : Set ZFSet.{u}) [TransitiveZF M] (A : ZFSet.{u}) : Prop :=
  ∃ f ∈ funsIn M A (finSubsetsIn M (ZFSet.sUnion A)),
    ∀ E ∈ A, apply f E ⊆ E ∧ apply f E ≠ ∅

/-- The axiom of multiple choice. -/
def MultipleChoiceIn (M : Set ZFSet.{u}) [TransitiveZF M] : Prop :=
  ∀ A ∈ M, (∀ E ∈ A, E ≠ ∅) → MultipleChoiceOn M A

end TopologyByExample.Forcing
