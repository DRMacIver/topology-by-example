/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.TallLevels.Generic
public import TopologyByExample.Forcing.Principles.Sentences
public import TopologyByExample.Forcing.Ambient.Ordinals

/-!
# Consistency of tall partial orders

The property is stated directly on the von Neumann ordinal in
the universe of sets. Its formula is uniform in transitive models.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.TallOrder

open ZFSet TransitiveModel

open TreePoset CaptureFormula FormulaMeta

private theorem aleph_term (n : ℕ) : Term.{u} fun V _ _ ↦ alephNatIn V n := by
  induction n with
  | zero =>
    change Term.{u} fun _ _ _ ↦ ZFSet.omega
    uform_auto
  | succ n h => exact term_cardSuccIn h

theorem has_sentence (n : ℕ) :
    HasSentence.{u} fun V _ ↦ InModel V (alephNatIn V n) := by
  apply HasSentence.of_uniform
  refine app₁ (R := fun V _ ↦ InModel V) ?_ (aleph_term n)
  unfold InModel Shape Rel
  uform_auto

/-- Existence of the required order on the second successor of ℵₙ. -/
def Principle (n : ℕ) : Prop :=
  InModel (Set.univ : Set ZFSet.{0}) (Ordinal.omega ((n + 2 : ℕ) : Ordinal.{0})).toZFSet

/-- A consistency certificate for the order at any finite pair of successive alephs. -/
def consistent (n : ℕ) : ConsistentWithZFC (Principle n) :=
  Classical.choice (HasSentence.consistent (has_sentence (n + 2))
    (by unfold Principle; rw [alephNatIn_univ]) (exists_model n))

/-- The instance for height ω₂. -/
def heightTwo : ConsistentWithZFC (Principle 0) := consistent 0

/-- The instance for height ω₃. -/
def heightThree : ConsistentWithZFC (Principle 1) := consistent 1

end TopologyByExample.Forcing.TallOrder
