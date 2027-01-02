/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Internal.Basic

/-!
# Three alternatives for infinite compact Hausdorff spaces

A copy of βℕ in a compact Hausdorff space can be witnessed by a sequence.
Every partition of its indices into two sets has images with disjoint
closures. Unlike a list of ultrafilters, this formulation only requires
a sequence of points. It quantifies over *all* partitions in the model.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.Internal

open TransitiveModel

variable (M : Set ZFSet.{u}) [TransitiveZF M]

/-- Membership in the closure of the image of a set of indices. -/
def AdherentImage (τ f A x : ZFSet.{u}) : Prop :=
  ∀ U ∈ τ, x ∈ U → ∃ n ∈ A, apply f n ∈ U

/-- A sequence witnessing a copy of βℕ in a compact Hausdorff space. -/
def BetaSequence (X τ f : ZFSet.{u}) : Prop :=
  ∀ A ∈ powersetIn M ZFSet.omega, ∀ x ∈ X,
    AdherentImage τ f A x → ¬ AdherentImage τ f (ZFSet.omega \ A) x

/-- Every open neighbourhood of the point includes a member of a fixed
countable family of nonempty open sets. They need not contain the point. -/
def CountablePiCharacter (τ x : ZFSet.{u}) : Prop :=
  ∃ ℬ ∈ powersetIn M τ, IsCountableIn M ℬ ∧ (∀ V ∈ ℬ, V ≠ ∅) ∧
    ∀ U ∈ τ, x ∈ U → ∃ V ∈ ℬ, V ⊆ U

/-- An injective convergent sequence in the model. -/
def NontrivialSequence (X τ : ZFSet.{u}) : Prop :=
  ∃ f ∈ funsIn M ZFSet.omega X, ∃ x ∈ X,
    (∀ n ∈ ZFSet.omega, ∀ k ∈ ZFSet.omega, apply f n = apply f k → n = k) ∧
      ConvergesAlong τ f ZFSet.omega x

/-- The three alternatives in their internal form. -/
def I : Prop := ForSpaces M fun X τ ↦ ¬ IsFiniteIn M X → Compact M X τ → Hausdorff X τ →
  (∃ f ∈ funsIn M ZFSet.omega X, BetaSequence M X τ f) ∨
    (∃ x ∈ X, CountablePiCharacter M τ x) ∨ NontrivialSequence M X τ

end TopologyByExample.Forcing.Internal
