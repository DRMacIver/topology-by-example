/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Logic.Operations

/-!
# Three alternatives in the membership language

A partition test for a sequence, a countable local π-base or an
injective convergent sequence. The partition can be any internal set.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.MembershipModel.Topology

open ZFFormula

variable (M : MembershipModel.{u})

/-- x belongs to the closure of the values of f on A. -/
def AdherentImage (τ f A x : M.Domain) : Prop :=
  ∀ U ∈ τ, x ∈ U → ∃ n ∈ A, ValueIn M f n U

derive_membership AdherentImage

/-- Complementary sets of indices have images with disjoint closures. -/
def BetaSequence (w X τ f : M.Domain) : Prop :=
  ∀ A, A ⊆ w → ∀ x ∈ X, AdherentImage M τ f A x →
    ∃ D, Difference M w A D ∧ ¬ AdherentImage M τ f D x

derive_membership BetaSequence

/-- A countable family of nonempty opens refines every neighbourhood of x. -/
def CountablePiCharacter (w τ x : M.Domain) : Prop :=
  ∃ D, D ⊆ τ ∧ M.BoundedBy D w ∧ (∀ U ∈ D, ∃ y, y ∈ U) ∧
    ∀ U ∈ τ, x ∈ U → ∃ V ∈ D, V ⊆ U

derive_membership CountablePiCharacter

/-- Distinct indices in the specified domain have distinct values. -/
def InjectiveOn (X f : M.Domain) : Prop :=
  ∀ x ∈ X, ∀ y ∈ X, At M f x fun a => At M f y fun b => a = b → x = y

derive_membership InjectiveOn unfolding At

/-- An injective sequence converges to a point of X. -/
def NontrivialSequence (w X τ : M.Domain) : Prop :=
  ∃ f, M.Maps w X f ∧ ∃ x ∈ X, InjectiveOn M w f ∧ Along M w τ f w x

derive_membership NontrivialSequence

/-- Each infinite compact Hausdorff space satisfies one of the three alternatives. -/
def I : Prop := ∃ w, M.Naturals w ∧ ForSpaces M fun X τ =>
  ¬ Finite M w X → Compact M w X τ → Hausdorff M X τ →
    (∃ f, M.Maps w X f ∧ BetaSequence M w X τ f) ∨
      (∃ x ∈ X, CountablePiCharacter M w τ x) ∨ NontrivialSequence M w X τ

derive_membership I unfolding ForSpaces

end TopologyByExample.Forcing.MembershipModel.Topology
