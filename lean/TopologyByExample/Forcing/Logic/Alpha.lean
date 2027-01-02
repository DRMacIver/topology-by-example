/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Logic.Operations

/-!
# The two α-properties in the membership language

The amalgam belongs to the model. Countability of its inputs is
required separately for each set, without simultaneous enumerations.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.MembershipModel.Topology

open ZFFormula

variable (M : MembershipModel.{u})

/-- A countably infinite set almost contained in every neighbourhood of x. -/
def ConvergingSet (w τ x D : M.Domain) : Prop :=
  M.BoundedBy D w ∧ ¬ Finite M w D ∧ ∀ U ∈ τ, x ∈ U → FiniteDifference M w D U

derive_membership ConvergingSet

/-- Amalgamate a sequence of converging sets using the comparison R. -/
def Amalgamates (w : M.Domain) (R : M.Domain → M.Domain → Prop) (X τ : M.Domain) : Prop :=
  ∀ x ∈ X, ∀ s, Subsets M w X s →
    (∀ n ∈ w, At M s n (ConvergingSet M w τ x)) →
    ∃ A, A ⊆ X ∧ (∀ y ∈ A, ∃ n ∈ w, At M s n fun D => y ∈ D) ∧
      ConvergingSet M w τ x A ∧ ∀ n ∈ w, At M s n fun D => R D A

/-- Each input set is almost contained in the amalgam. -/
def AlphaOne (w X τ : M.Domain) : Prop := Amalgamates M w (FiniteDifference M w) X τ

derive_membership AlphaOne unfolding Amalgamates At

/-- Each input set meets the amalgam in an infinite set. -/
def AlphaTwo (w X τ : M.Domain) : Prop :=
  Amalgamates M w (fun D A => ¬ FiniteIntersection M w D A) X τ

derive_membership AlphaTwo unfolding Amalgamates At

/-- Every α₂ space is α₁. -/
def Al : Prop := ∃ w, M.Naturals w ∧ ForSpaces M fun X τ =>
  AlphaTwo M w X τ → AlphaOne M w X τ

derive_membership Al unfolding ForSpaces

end TopologyByExample.Forcing.MembershipModel.Topology
