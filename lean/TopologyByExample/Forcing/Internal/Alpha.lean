/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Internal.Basic

/-!
# The α-properties inside the model

A converging set is countably infinite and all but finitely many of its
points lie in each neighbourhood of the limit. The input is a sequence
of such sets. In both cases the amalgam is drawn from their union.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.Internal

open TransitiveModel

variable (M : Set ZFSet.{u}) [TransitiveZF M]

/-- A countably infinite set converging to a point. -/
def ConvergingSet (τ x D : ZFSet.{u}) : Prop :=
  IsCountableIn M D ∧ ¬ IsFiniteIn M D ∧ ∀ U ∈ τ, x ∈ U → IsFiniteIn M (D \ U)

/-- Amalgamation with a prescribed relation between each input set and the witness. -/
def Amalgamates (R : ZFSet.{u} → ZFSet.{u} → Prop) (X τ : ZFSet.{u}) : Prop :=
  ∀ x ∈ X, ∀ s ∈ funsIn M ZFSet.omega (powersetIn M X),
    (∀ n ∈ ZFSet.omega, ConvergingSet M τ x (apply s n)) →
    ∃ A ∈ powersetIn M X, (∀ y ∈ A, ∃ n ∈ ZFSet.omega, y ∈ apply s n) ∧
      ConvergingSet M τ x A ∧ ∀ n ∈ ZFSet.omega, R (apply s n) A

/-- The amalgam contains almost every point of every input set. -/
def AlphaOne (X τ : ZFSet.{u}) : Prop :=
  Amalgamates M (fun D A ↦ IsFiniteIn M (D \ A)) X τ

/-- The amalgam meets every input set in infinitely many points. -/
def AlphaTwo (X τ : ZFSet.{u}) : Prop :=
  Amalgamates M (fun D A ↦ ¬ IsFiniteIn M (D ∩ A)) X τ

/-- Every α₂ space is α₁. -/
def Al : Prop := ForSpaces M fun X τ ↦ AlphaTwo M X τ → AlphaOne M X τ

end TopologyByExample.Forcing.Internal
