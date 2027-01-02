/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Logic.Statement
public import TopologyByExample.Forcing.Symmetric.Interval

/-!
# Keeping counterexamples while changing Choice

A property is stable at a model if one old set suffices to control it
in any extension with the indicated sequence agreement. Take unions to
keep several witnesses in the very same extension. Stability uses the
property of the lower model directly, without a choice of a sentence.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel

/-- Protecting one ground set guarantees the assertion upstairs. -/
def StableAbove (M : Set ZFSet.{u}) [TransitiveZF M] (P : ZFProperty.{u}) : Prop :=
  ∃ X ∈ M, ∀ {N : Set ZFSet.{u}} [TransitiveZF N] (e : Agreement M N),
    e.Protects X → P N

namespace StableAbove

variable {M : Set ZFSet.{u}} [TransitiveZF M] {P Q : ZFProperty.{u}}

theorem and (hp : StableAbove M P) (hq : StableAbove M Q) :
    StableAbove M (fun N _ ↦ P N ∧ Q N) := by
  obtain ⟨X, hx, h⟩ := hp
  obtain ⟨Y, hy, k⟩ := hq
  exact ⟨X ∪ Y, union_mem hx hy, fun e hu ↦ ⟨h e (hu.left hx), k e (hu.right hy)⟩⟩

theorem no_choice {V : CTM.{u}} (h : StableAbove V.carrier P) :
    ∃ N : CTMOf.{u} DependentChoiceIn, V.carrier ⊆ N.carrier ∧ ¬ ChoiceIn N.carrier ∧
      P N.carrier := by
  obtain ⟨X, hx, h⟩ := h
  obtain ⟨E, he⟩ := Symmetric.Interval.exists_protecting hx
  exact ⟨E.middle, E.lower.subset, E.no_choice, h E.lower he.1⟩

end StableAbove

end TopologyByExample.Forcing
