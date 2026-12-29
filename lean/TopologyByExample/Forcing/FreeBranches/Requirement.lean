/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.FreeBranches.Basic
public import TopologyByExample.Forcing.FreeBranches.LocalTests
public import TopologyByExample.Forcing.ProperIteration.Pic
public import TopologyByExample.Forcing.ProperModels.BigFamilyRows
public import TopologyByExample.Forcing.ProperPreservation.Intervals

/-!
# Preservation requirements for the free set stages

A single pair of ground model relations is enough at every stage. Directed rows give
the test for the bounding number and shrinking intervals the simultaneous test for
bounding and splitting.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.FreeBranches

open ProperIteration ProperPreservation

/-- The two types of row systems used in these iterations. -/
@[expose] def Admissible (V : Set ZFSet.{u}) (e r : ZFSet.{u}) : Prop :=
  FilterMiller.DirectedRows e r ∨ ∃ p ∈ V, IsTripleCode p ∧ e = intervalRows p ∧ r = shrinking p

/-- The same system can be tested in every extension. -/
theorem Admissible.mono {V W : Set ZFSet.{u}} {e r : ZFSet.{u}} (h : Admissible V e r)
    (hw : V ⊆ W) : Admissible W e r := by
  rcases h with h | ⟨p, hp, h⟩
  exacts [.inl h, .inr ⟨p, hw hp, h⟩]

/-- An order with the proper isomorphism condition that frees every old thin relation
and admits local tests for the prescribed pair. -/
@[expose] def HasStep : Prop :=
  ∀ (N : CTM.{u}), CHIn N.carrier → ∀ e ∈ N.carrier, ∀ r ∈ N.carrier,
    Admissible N.carrier e r → ∃ P : ForcingPoset N.carrier, P.one = ∅ ∧ IsPicIn N.carrier P ∧
      LocalTests N.carrier P.P P.le e r ∧ AddsFree N P

end TopologyByExample.Forcing.FreeBranches
