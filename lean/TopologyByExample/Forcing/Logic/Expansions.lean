/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Logic.Separation
public import TopologyByExample.Forcing.Logic.Operations
public import TopologyByExample.Forcing.Logic.Ordinals

/-!
# Disjoint expansions and the first uncountable ordinal

The cardinal bound in F uses the Hartogs number of the model's naturals.
Both the assignment of open sets and its domain are objects of the model.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.MembershipModel.Topology

open ZFFormula

variable (M : MembershipModel.{u})


/-- An indexed family of pairwise disjoint opens around the points of D. -/
def DisjointExpansion (X τ D : M.Domain) : Prop :=
  ∃ f, Subsets M D X f ∧
    (∀ x ∈ D, At M f x fun U => U ∈ τ ∧ x ∈ U) ∧
    ∀ x ∈ D, ∀ y ∈ D, x ≠ y →
      At M f x fun U => At M f y fun V => ∀ z ∈ U, z ∉ V

derive_membership DisjointExpansion unfolding At

/-- In a normal first-countable T₁ space a closed discrete set of size at most ℵ₁ has a
disjoint open expansion. -/
def F : Prop := ∃ w, M.Naturals w ∧ ∃ κ, M.Hartogs w κ ∧ ForSpaces M fun X τ =>
  Normal M X τ → T1 M X τ → FirstCountable M w X τ →
    ∀ D, D ⊆ X → Closed M X τ D → DiscreteIn M τ D →
      M.BoundedBy D κ → DisjointExpansion M X τ D

derive_membership F unfolding ForSpaces

end TopologyByExample.Forcing.MembershipModel.Topology
